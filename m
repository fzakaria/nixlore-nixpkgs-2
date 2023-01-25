From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Wed, 25 Jan 2023 17:33:45 +0000
Message-ID: <108984.c1403986622@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1403986622
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> supposedly based on

This was outdated information then. Thanks for correcting me.

I was thinking about the VM tests in my last comment. It'd be far easier to add Apple Virtualisation support if it's just for the `darwin.builder`, as it that's a simple entrypoint. I guess you'd have to figure out
 - how to invoke Apple Virtualization from the command line. Some apple command? UTM? Custom program?
 - create a new module with a new option that holds the Apple Virtualization invocation
   - figure out which NixOS options hold the image and kernel
 - change the `darwin.builder` package to get that option instead of the qemu one
