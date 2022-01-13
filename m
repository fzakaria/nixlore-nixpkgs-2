From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Add routes from interfaces to [Route] section of .network file
Date: Thu, 13 Jan 2022 16:25:41 +0000
Message-ID: <144590.c1012296732@nixpkgs.nixlore.dev>
In-Reply-To: <144590@nixpkgs.nixlore.dev>
References: <144590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144590#issuecomment-1012296732
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You must open a paragraph inside the <warning> block.
Don't ask me why, thankfully docbook well be gone soon.

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index e5457546907..ac51f130ba8 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -213,10 +213,10 @@ let
         type = with types; listOf (submodule (routeOpts 4));
         description = ''
           List of extra IPv4 static routes that will be assigned to the interface.
-          <warning>If the route type is the default <literal>unicast</literal>, then the scope is
+          <warning><para>If the route type is the default <literal>unicast</literal>, then the scope is
           set differently depending on the value of <option>networking.useNetworkd</option>:
           the script-based backend sets it to <literal>link</literal>, while networkd sets
-          it to <literal>global</literal>.</warning>
+          it to <literal>global</literal>.</para></warning>
           If you want consistency between the two implementations,
           set the scope of the route manually with
           <literal>networking.interfaces.eth0.ipv4.routes = [{ options.scope = "global"; }]</literal>

On 13-01-22, Luflosi wrote:
> Thank you. Do you know why the "Build NixOS manual" test is failing?
>
> --
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/144590#issuecomment-1012129681
> You are receiving this because you were mentioned.
>
> Message ID: ***@***.***>
