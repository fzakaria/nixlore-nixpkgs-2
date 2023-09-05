From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add (pybktree and) umi_tools
Date: Tue, 05 Sep 2023 21:31:34 +0000
Message-ID: <197920.rc1316430773@nixpkgs.nixlore.dev>
In-Reply-To: <197920.patch.0de0359de52b@nixpkgs.nixlore.dev>
References: <197920@nixpkgs.nixlore.dev> <197920.patch.0de0359de52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197920#discussion_r1316430773
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/umi_tools/default.nix b/pkgs/development/python-modules/umi_tools/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";
> +    sha256 = "07yl14jiziksiplnqyfl08axpg8wrlk13m8szqkx4zpw6070yih4";
> +  };
> +
> +  nativeBuildInputs = [ gcc zlib ];
> +  propagatedBuildInputs = with pythonPackages; [

Please add these inputs to the lambda parameters at the top of the file. Otherwise they are not possible to be overridden by downstream users.

```suggestion
  propagatedBuildInputs = [
```
