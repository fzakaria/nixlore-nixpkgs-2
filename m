From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3sup: init at 0.11.3
Date: Sun, 13 Feb 2022 11:35:14 +0000
Message-ID: <159589.rc805321130@nixpkgs.nixlore.dev>
In-Reply-To: <159589.rc805240677@nixpkgs.nixlore.dev>
References: <159589@nixpkgs.nixlore.dev> <159589.rc805240677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159589#discussion_r805321130
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3sup/default.nix b/pkgs/applications/networking/cluster/k3sup/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/alexellis/k3sup";
> +    description = "Bootstrap Kubernetes with k3s over SSH";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ welteki ];
> +    platforms = [

We don't want platforms set unnecessarily as it end up being cargo culted in other derivations, please remove them. They should be removed from `arkade` and `fass-cli` as well but I can to that in another PR.
