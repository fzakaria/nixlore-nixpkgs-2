From: "madsmtm" <madsmtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start VMs using UTM on aarch64-darwin
Date: Thu, 17 Aug 2023 11:47:06 +0000
Message-ID: <244663.c1682144344@nixpkgs.nixlore.dev>
In-Reply-To: <244663@nixpkgs.nixlore.dev>
References: <244663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244663#issuecomment-1682144344
X-GitHub-Login: madsmtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it by adding write permissions for the current user to `efi_vars.fd`. Something like:
```console
chmod +uw ~/Library/Containers/com.utmapp.UTM/Data/Documents/[VM NAME].utm/Data/efi_vars.fd
```
