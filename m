From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flakes: add a module list and the script to create it
Date: Fri, 03 Sep 2021 09:52:03 +0000
Message-ID: <136517.c912412796@nixpkgs.nixlore.dev>
In-Reply-To: <136517@nixpkgs.nixlore.dev>
References: <136517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136517#issuecomment-912412796
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see how this pr slightly improves ease of use, but I don't think it outweighs the costs.

- This list can go out of date.
- The modules go from having 1.5 name to 2.5 names: file name, nixosModules name and often an `enable` option path. If the goal is to rename modules entirely, to remove the needless hierarchy, I'd support that.
- Exposing these in the flake suggests that they're a dependable interface, but they're not.

The problem was with the undeclared `inputs` and its solution does not require this pr.

Did you try using the lexical scope? `specialArgs` should be unnecessary when you can use the lexical scope instead. Previously this often wasn't an option because most tools expected configs in separate files, so we have to do some unlearning :).

```diff
-  outputs = { self, nixpkgs, mynixpkgs }: {
+  outputs = inputs@{ self, nixpkgs, mynixpkgs }: {

     nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
       system = "x86_64-linux";
       modules = [
         mynixpkgs.nixosModules.pipewire-pipewire
-        ({ pkgs, inputs, ... }: {
+        ({ pkgs, ... }: {
           disabledModules = [ "services/desktops/pipewire/pipewire.nix" ];

```
