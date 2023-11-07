From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: 2.1.53 -> 2.1.54
Date: Tue, 07 Nov 2023 15:32:35 +0000
Message-ID: <240851.rc1385113898@nixpkgs.nixlore.dev>
In-Reply-To: <240851.rc1384116849@nixpkgs.nixlore.dev>
References: <240851@nixpkgs.nixlore.dev> <240851.rc1384116849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240851#discussion_r1385113898
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -271,7 +271,7 @@ in
>                sub_filter '"/BASE_PATH/monacoeditorwork/' '"$http_x_ingress_path/assets/';
>                sub_filter 'return"/BASE_PATH/"' 'return window.baseUrl';
>                sub_filter '<body>' '<body><script>window.baseUrl="$http_x_ingress_path/";</script>';
> -              sub_filter_types text/css application/javascript;
> +              sub_filter_types text/css text/javascript;

mailcap, which is a dependency of nginx, changed the MIME type of .js files from `application/javascript` to `text/javascript` (see the diff linked in the PR description). So I changed the usages of the old mime type to match.

However, I looked at this half a year ago. There may have been more usages added since then. I'd have to revisit this update, and I don't have time currently. Closing this for now.
