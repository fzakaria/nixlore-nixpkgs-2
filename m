From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use custom filesystems inside a virtual machine with bootloader?
Date: Fri, 28 Apr 2023 13:45:55 +0000
Message-ID: <228572.c1527590198@nixpkgs.nixlore.dev>
In-Reply-To: <228572@nixpkgs.nixlore.dev>
References: <228572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228572#issuecomment-1527590198
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, original author of the patch which broke your usecase, apologies for this, we tested it over nixpkgs but no one had usecases like yours, so I am discovering it.

My intuition is the following: `make-disk-image` is responsible for that assert error, it has no way to know you want to pass a GPT partition table because you are doing it in a string fashion in the initrd and useDefaultFilesystems pass `none` as partition table.

Obviously, now the semantic question is: should `useDefaultFilesystems = false;` still take care of the *default* partition table?

If the answer is yes, then we probably want a `useDefaultPartitionTable` option in the future and make it clear that partition table setup is assured by the QEMU test infrastructure, you only have to deal with partitions.

If the answer is no, I am not really certain what is the best way.
Clearly, the user would need to provide the system image in that case and fill out all the blanks for the exact usecase they want to have.

It might be much more complicated because some of them relies on knowledge on what is a closure information is, etc.
But it would provide maximum flexibility towards those usecases.
