From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Thu, 09 Feb 2023 15:01:35 +0000
Message-ID: <99280.c1424328105@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1424328105
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerekMaffett Seems like a typical NixOS linking issue, where a binary is trying to access a loader and some libraries, and it cannot find them because they're not in the regular Linux filesystem locations.  Probably can be fixed by using `autoPatchElf` in the components' derivations, I'll see if I can make a fix.  In the meantime, you should be able to run it anyway with `steam-run`:

```sh
steam-run cloud-run-proxy
```

For more details about this issue, see https://unix.stackexchange.com/questions/522822/different-methods-to-run-a-non-nixos-executable-on-nixos
