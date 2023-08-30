From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mautrix-signal crashes at startup
Date: Wed, 30 Aug 2023 02:42:21 +0000
Message-ID: <248379.c1698405434@nixpkgs.nixlore.dev>
In-Reply-To: <248379@nixpkgs.nixlore.dev>
References: <248379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248379#issuecomment-1698405434
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello

I've learned that the mautrix-signal python package is no longer going to receive any updates as they are currently rewriting it in Go, so a fix from them (to use newer mautrix) will not happen soon (I mean never, just that the go port wont have that particular issue)

Until the go port is ready to be used, I've made the below override for myself, which effectively undoes [this](https://github.com/NixOS/nixpkgs/commit/07dcfda49ebffdddfd61a19b8cdf6f8f5fe34940) commit for the mautrix dependency

```nix
let
  mautrix-signal = pkgs.mautrix-signal.override {
    python3 = pkgs.python3.override {
      packageOverrides = self: super: {
        mautrix = super.mautrix.overrideAttrs (attrs: rec {
          name = "mautrix-0.19.16-forced";
          src = pkgs.fetchFromGitHub {
            owner = "mautrix";
            repo = "python";
            rev = "refs/tags/v0.19.16";
            hash = "sha256-aZlc4+J5Q+N9qEzGUMhsYguPdUy+E5I06wrjVyqvVDk=";
          };
          checkInputs = attrs.checkInputs ++ [ self.sqlalchemy ];
          SQLALCHEMY_SILENCE_UBER_WARNING = 1;
          disabledTestPaths = [ "mautrix/client/state_store/tests/store_test.py" ];
        });
      };
    };
  };```
