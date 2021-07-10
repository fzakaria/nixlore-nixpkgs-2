From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] psi-plus: add more build options
Date: Sat, 10 Jul 2021 04:05:54 +0000
Message-ID: <129710.rc667286075@nixpkgs.nixlore.dev>
In-Reply-To: <129710.rc666857708@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev> <129710.rc666857708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710#discussion_r667286075
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -21,20 +43,30 @@ mkDerivation rec {
> [...]
> +    "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
> +  ] ++ (
> +    assert builtins.all builtins.isString extraCmakeFlags; extraCmakeFlags
> +  );
> +
> +  nativeBuildInputs =
> +    [ cmake qttools ]
> +    ++ lib.optional enablePsiMedia pkg-config;

@SuperSandro2000 
1. `nixpkgs-fmt` does not change the style of indentation
2. `nixpkgs-fmt` touches other stuff as you can see
3. > Just follow it, it is used everywhere in nixpkgs and does not cause unnecessary merge conflicts.

   The style I used also targeted to avoid merge conflicts. To be patch friendly. I showed you some examples that are not obvious how to approach. For instance that one with the lack of indentation before `++`, there would be a merge conflicts when a change comes.

   ``` nix
   buildInputs = [
   # ...
   ++ lib.optional (chatType == "webengine") qtwebengine;
   ```

   Consider this if it was fixed and another entry was added:

   ``` nix
   buildInputs = [
     # ...
   ] ++ lib.optional (chatType == "webkit") qtwebkit
     ++ lib.optional (chatType == "webengine") qtwebengine
     ++ lib.optionals foo [
     # ...
   ];
   ```

   Imagine the last record appeared the latest. Doesn’t this look weird?

4. If you show me the logic, the standard, I will follow. What I see now is 2 suggestions that are in conflicts with each other as they are using different indentation style.
