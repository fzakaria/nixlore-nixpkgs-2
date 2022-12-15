From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 14:51:12 +0000
Message-ID: <192285.rc1049736055@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045148002@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045148002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049736055
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/akkoma.nix b/nixos/tests/akkoma.nix
> @@ -0,0 +1,120 @@
> [...]
> +  '';
> +
> +  sendToot = pkgs.writers.writeBashBin "sendToot" ''
> +    set -eu -o errtrace -o pipefail
> +
> +    export REQUESTS_CA_BUNDLE="/etc/ssl/certs/ca-certificates.crt"
> +
> +    echo '${userPassword}' | toot login_cli -i "akkoma.nixos.test" -e "jamy@nixos.test"

Ah, sorry, I didn't realize that. I've added a comment about the way pleroma_ctl is installed. Assuming we keep the current way there is obviously nothing different you should be doing here.
