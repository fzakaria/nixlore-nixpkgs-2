From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Thu, 09 Dec 2021 09:35:32 +0000
Message-ID: <149241.c989673043@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-989673043
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> found an existing issue for this #141824
> 
> and a existing pr #143981 please take a look and discuss and decide which one of the approaches is better

I made #143981 but I'll try to be as objective as I can:

Main advantages of this PR:

 - The pin/passphrase can be reused across different LUKS devices as it resides in RAM using RAMFS for the lifecycle of the boot sequence.


Disadvantages:
 - It has to be stressed that other processes and applications can still access this file, and we can't track which processes accesses it and when. The file also has to be **carefully shredded** after the boot has been completed (which this PR is not doing correctly, it should use `shred` rather than `rm` to make sure it is really vanished).

Main advantages #143981:

 - Named pipe also resides in RAM, but is directly sent to the decryption process (in our case, `fido2luks`), after the data has arrived at the process, it is gone. There's no need to worry about leaking your pin, as long as `fido2luks` got your key, you know you're safe and no one else has it. Accidental wrong handling of the named pipe will not result in the pin or passphrase still residing in RAM
 
Disadvantages:

 - Using `fido2luks` in NixOS twice will result in being asked for the same pin twice. This is something I haven't thought about as I only open 1 drive at a time at boot, I have more than 1 LUKS drive, but open those after I booted in the desktop.


## Conclusion

While my solution is technically the most secure, I acknowledge that typing your pin more than once is also a potential threat (think of entering your pin in public or someone looking over your shoulder).

If it is common to open more than 1 LUKS drive at boot, I suggest a mix of both PRs in where we store the pin in a variable (so that only the TTY could access it but not the processes that are spawned, unless explicitly supplied the variable to said process as an argument).

We can then create a named pipe, pass the variable to the pipe and use it in `fido2luks` as often as we need. Then we clear the variable at the end. This leaves the smallest space for human error, and also gives us the ability to reuse a key using the same strength of security.
