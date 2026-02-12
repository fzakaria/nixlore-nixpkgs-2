From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: Secrets provided in arguments are exposed to unprivileged users
Date: Thu, 12 Feb 2026 19:42:30 +0000
Message-ID: <156400.c3893019584@nixpkgs.nixlore.dev>
In-Reply-To: <156400@nixpkgs.nixlore.dev>
References: <156400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156400#issuecomment-3893019584
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many years ago I wrote a kernel patch that address this issue. A very similar feature was introduced in Linux 3.2.

The reason a kernel patch was needed to resolve this issue (besides just never using secrets as command parameters) is because this traces back to a syscall returning process data. It is fairly trivial to modify the kernel such that it only returns processes belonging to either that user, or that users group depending on the executable permissions (this adds a little more overhead), or if that user is root, all processes. My use case for that was very specific and not something I ever shared upstream as I assume that if the linux kernel maintainers wanted it to work like this they would have made it that way.

### TLDR;
Obvously the best way to handle this is to keep environment variables out of the command itself, but that may not always be possible, so if your system does this in a shared environment it should be sure to mount [proc](https://man7.org/linux/man-pages/man5/proc.5.html) with [hidepid](https://man7.org/linux/man-pages/man5/proc.5.html) set to a value other than 0. 
```
       The proc filesystem supports the following mount options:

       hidepid=n (since Linux 3.3)
              This option controls who can access the information in
              /proc/pid directories. 
```
