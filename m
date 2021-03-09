From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns-tools: init at 21.1
Date: Tue, 09 Mar 2021 00:48:53 +0000
Message-ID: <115459.rc589857080@nixpkgs.nixlore.dev>
In-Reply-To: <115459.patch.74a98d52d7e7@nixpkgs.nixlore.dev>
References: <115459@nixpkgs.nixlore.dev> <115459.patch.74a98d52d7e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115459#discussion_r589857080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/cjdns-tools/wrapper.sh b/pkgs/tools/admin/cjdns-tools/wrapper.sh
> @@ -0,0 +1,29 @@
> [...]
> +
> +  echo
> +  echo "Commands:" $(find @@out@@/tools -maxdepth 1 -type f| sed -r "s|.+/||g")
> +
> +  _sh=$(which sh)
> +  PATH="@@out@@/tools" PS1="cjdns\$ " "$_sh"
> +else
> +  if [ ! -e "@@out@@/tools/$1" ]; then

```suggestion
  if [[ ! -e @@out@@/tools/$1 ]]; then
```
