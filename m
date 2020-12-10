From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.[psautohint, afdko]: disable slow & failing tests
Date: Thu, 10 Dec 2020 22:40:48 +0000
Message-ID: <106464.c742845692@nixpkgs.nixlore.dev>
In-Reply-To: <106464@nixpkgs.nixlore.dev>
References: <106464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106464#issuecomment-742845692
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Alternatively, you CAN override ``pytestCheckHook``:

```nix
{
  checkInputs = [ (pytestCheckHook.override{ pytest = pytest_5; }) pytestcov pytest_xdist ];
}
```
Builds cleanly for me. Can confirm that it passes with the "test_hashmap_old_version" test enabled.
