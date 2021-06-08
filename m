From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move CompCert into coqPackages.
Date: Tue, 08 Jun 2021 16:32:26 +0000
Message-ID: <126214.rc647609605@nixpkgs.nixlore.dev>
In-Reply-To: <126214.rc647517593@nixpkgs.nixlore.dev>
References: <126214@nixpkgs.nixlore.dev> <126214.rc647517593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126214#discussion_r647609605
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/compcert/default.nix b/pkgs/development/coq-modules/compcert/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  defaultVersion =  with versions; switch coq.version [
> +      { case = range "8.8" "8.11";  out = "3.7"; }
> +      { case = range "8.12" "8.13"; out = "3.8"; }
> +    ] null;
> +
> +  release = {
> +    "3.7".sha256 = "1h4zhk9rrqki193nxs9vjvya7nl9yxjcf07hfqb6g77riy1vd2jr";
> +    "3.8".sha256 = "1gzlyxvw64ca12qql3wnq3bidcx9ygsklv9grjma3ib4hvg7vnr7";

Fixed and now the default unqualified attribute `compcert` is set at version 3.9 as before.
