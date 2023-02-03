From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Fri, 03 Feb 2023 23:39:36 +0000
Message-ID: <176828.c1416532502@nixpkgs.nixlore.dev>
In-Reply-To: <176828@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#issuecomment-1416532502
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One thing that wasn't clean was handling what to do if the key file was missing so I added the extra else block [here](https://github.com/NixOS/nixpkgs/pull/176828/files#diff-0e36ad76d4195902c9910dea27b7bcfcf390a5af1c811c920a11dea6db668429R240)
> 
> Hm? The else block was where the password fallback was already happening. You've _added_ a new password fallback code path when the key file fails.

So I removed the assertion since it wasn't necessary and cleaned up the extraneous commits. 

As far as the extra new password fallback after the keyfile fails, the main reason for adding this is to support multiple ways to unlock a key. There are various use cases where you may have old keyfiles that will fail but still want to get into a machine and have added a password to unlock the disk.
