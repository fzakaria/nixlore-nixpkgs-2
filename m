From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convenient-test-manager: init at 1.2.1
Date: Mon, 02 Jan 2023 20:44:11 +0000
Message-ID: <208778.rc1060184703@nixpkgs.nixlore.dev>
In-Reply-To: <208778.patch.1bfe5dcdc92a@nixpkgs.nixlore.dev>
References: <208778@nixpkgs.nixlore.dev> <208778.patch.1bfe5dcdc92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208778#discussion_r1060184703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convenient_test_manager/default.nix b/pkgs/development/tools/convenient_test_manager/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "flutter_convenient_test";
> +    rev = "v${version}";
> +    sha256 = "sha256-f0+nATpBAd+3ELRq7dfKi9HCawgF3LAAs0UqYjnKCPw=";
> +  };
> +  vendorHash = "sha256-0VZizwFlUfvrXLMn5iya2UMLcHhn5GtKaj2zekhqPS0=";
> +  sourceRoot = "source/packages/${packageName}";
> +  pname = packageName;
> +  nativeBuildInputs = [ libvlc ];

```suggestion
flutter.mkFlutterApp {
  pname = "convenient-test-manager";
  version = "1.2.1";

  src = fetchFromGitHub {
    owner = "fzyzcjy";
    repo = "flutter_convenient_test";
    rev = "v${version}";
    sha256 = "sha256-f0+nATpBAd+3ELRq7dfKi9HCawgF3LAAs0UqYjnKCPw=";
  };

  vendorHash = "sha256-0VZizwFlUfvrXLMn5iya2UMLcHhn5GtKaj2zekhqPS0=";
  sourceRoot = "source/packages/convenient_test_manager";

  buildInputs = [ libvlc ];
```
