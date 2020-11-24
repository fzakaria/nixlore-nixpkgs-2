From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Tue, 24 Nov 2020 14:31:02 +0000
Message-ID: <104770.rc529588315@nixpkgs.nixlore.dev>
In-Reply-To: <104770.rc529580398@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev> <104770.rc529580398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#discussion_r529588315
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -826,6 +832,17 @@ self: super: {
> [...]
> +    buildTools = [
> +      (super.callHackageDirect
> +        {
> +          pkg = "happy";
> +          ver = "1.19.12";
> +          sha256 = "0n1ri85hf1h9q5pwvfnddc79ahr9bk7hz8kirzrlyb81qzc3lpc9";
> +        }
> +        { })

yeah I thought maybe I wasn't allowed to use that in nixpkgs. :( I suspected the extra-packages is what I should use. too. (I asked on IRC but didn't get a reply *shrug*)

```
  build-tool-depends:
    alex:alex   ^>= 3.2.4,
    happy:happy ^>= 1.19,
```
