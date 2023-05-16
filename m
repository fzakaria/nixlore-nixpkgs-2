From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 1.14.2 -> 1.14.4
Date: Tue, 16 May 2023 11:41:04 +0000
Message-ID: <229923.rc1195035630@nixpkgs.nixlore.dev>
In-Reply-To: <229923.rc1185409918@nixpkgs.nixlore.dev>
References: <229923@nixpkgs.nixlore.dev> <229923.rc1185409918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229923#discussion_r1195035630
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -82,7 +82,7 @@ let
>      pname = "paperless-ngx-frontend";
>      inherit version src;
>  
> -    npmDepsHash = "sha256-wUlybMxnXLNmeu2z+RFFOHVEhH12XD3ZfMo5K+HSBpY=";
> +    npmDepsHash = "sha256-XTk4DpQAU/rI2XoUvLm0KVjuXFWdz2wb2EAg8EBVEdU=";
>  
>      nativeBuildInputs = [

My bad for dismissing this as "always has been broken". I've went back and took a look at various old updates. It seems as if the tests on darwin have been mostly failing ever since paperless-ngx [came to nixpkgs](https://github.com/NixOS/nixpkgs/pull/168288/checks?check_run_id=5994130492), but that usually appears to be due to [tests](https://github.com/NixOS/nixpkgs/pull/192260/checks?check_run_id=8569525352) [timing out](https://github.com/NixOS/nixpkgs/pull/209591/checks?check_run_id=10504338496).

But yeah, after looking at the logs again, you'ree right that this is fresh breakage and not the "always been broken" I assumed it to be. But I am unable to test / implement your proposed changes (lack of a darwin device), so I sadly can't clean up behind myself in this case :/

Again, apologies for being dismissive.
