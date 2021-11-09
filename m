From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Quote variable references
Date: Tue, 09 Nov 2021 04:43:08 +0000
Message-ID: <144838.rc745284502@nixpkgs.nixlore.dev>
In-Reply-To: <144838.rc744892948@nixpkgs.nixlore.dev>
References: <144838@nixpkgs.nixlore.dev> <144838.rc744892948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144838#discussion_r745284502
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
> @@ -146,7 +146,7 @@ checkLinkType() {
>  # When building static-pie executables we cannot have rpath
>  # set. At least glibc requires rpath to be empty
>  filterRpathFlags() {
> -    local linkType=$1 ret="" i
> +    local linkType=$1 ret i

> would you mind adding a declaration on a separate line with -a for ret. I think it makes it clearer that the variable is intended to be used as an array.

I could do, but are you sure you want me to change that? It would be redundant; you don't need to declare indexed arrays in Bash.

>  I have no idea what ret stands for, perhaps return?

Yeah, it's a strange part of Bash. It never returns anything other than an exit code, but based on how other languages work I think a lot of people think of the standard output as the "return value".
