From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wg-bond: init at 0.2.0
Date: Sat, 08 Aug 2020 18:44:46 +0000
Message-ID: <94864.rc467492955@nixpkgs.nixlore.dev>
In-Reply-To: <94864.rc467485112@nixpkgs.nixlore.dev>
References: <94864@nixpkgs.nixlore.dev> <94864.rc467485112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94864#discussion_r467492955
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wg-bond/default.nix b/pkgs/applications/networking/wg-bond/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +      lib.makeBinPath [ wireguard-tools ]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description = "Wireguard configuration manager";
> +    homepage = "https://gitlab.com/cab404/wg-bond";
> +    license = licenses.gpl3;

Yeah, that line is only instructions in the license terms, not an actual comment extending the permissions so `gpl3Only` is correct here. The project would either need to add comments to every source file, or at least clarify the license in `Cargo.toml` or `README` to allow future versions of the license.

GNU strongly recommends allowing the use of later licenses, see https://www.gnu.org/licenses/gpl-faq.html.en#VersionThreeOrLater. I would also recommend switching to that as soon as possible, since you need agreement of every code contributor to relicense code.
