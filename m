From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error on master since after 2021-01-02 09:24:30
Date: Sun, 03 Jan 2021 11:30:49 +0000
Message-ID: <108304.c753603104@nixpkgs.nixlore.dev>
In-Reply-To: <108304@nixpkgs.nixlore.dev>
References: <108304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108304#issuecomment-753603104
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New trace!

error: --- EvalError --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-env
at: (253:36) in file: /home/freddy/Code/libraries/nixpkgs_2/pkgs/os-specific/darwin/apple-sdk/default.nix

   252|     AppKit = stdenv.lib.overrideDerivation super.AppKit (drv: {
   253|       __propagatedImpureHostDeps = drv.__propagatedImpureHostDeps ++ [
      |                                    ^
   254|         "/System/Library/PrivateFrameworks/"

attribute '__propagatedImpureHostDeps' missing
------------------------------------------------------------------------------------------------------------------- show-trace -------------------------------------------------------------------------------------------------------------------
trace: while evaluating the attribute '__propagatedImpureHostDeps' of the derivation 'apple-framework-AppKit'
at: (68:5) in file: /home/freddy/Code/libraries/nixpkgs_2/pkgs/os-specific/darwin/apple-sdk/default.nix

    67|   framework = name: deps: stdenv.mkDerivation {
    68|     name = "apple-framework-${name}";
      |     ^
    69|

trace: while evaluating 'escapeShellArg'
at: (318:20) in file: /home/freddy/Code/libraries/nixpkgs_2/lib/strings.nix

   317|   */
   318|   escapeShellArg = arg: "'${replaceStrings ["'"] ["'\\''"] (toString arg)}'";
      |                    ^
   319|

trace: from call site
trace: while evaluating 'concatMapStringsSep'
at: (110:5) in file: /home/freddy/Code/libraries/nixpkgs_2/lib/strings.nix

   109|     # List of input strings
   110|     list: concatStringsSep sep (map f list);
      |     ^
   111|

trace: from call site
at: (65:6) in file: /home/freddy/Code/libraries/nixpkgs_2/pkgs/os-specific/darwin/apple-sdk/default.nix

    64|     substArgs = lib.concatMap (x: [ "--subst-var-by" x deps'."${x}" ]) (lib.attrNames deps');
    65|   in lib.escapeShellArgs substArgs;
      |      ^
    66|

trace: while evaluating 'mkFrameworkSubs'
at: (61:27) in file: /home/freddy/Code/libraries/nixpkgs_2/pkgs/os-specific/darwin/apple-sdk/default.nix

    60|
    61|   mkFrameworkSubs = name: deps:
      |                           ^
    62|   let

trace: from call site
at: (157:36) in file: /home/freddy/Code/libraries/nixpkgs_2/pkgs/os-specific/darwin/apple-sdk/default.nix

   156|         echo "Fixing re-exports in $tbd"
   157|         substituteInPlace "$tbd" ${mkFrameworkSubs name deps}
      |                                    ^
   158|

trace: while evaluating the attribute 'installPhase' of the derivation 'apple-framework-Cocoa'
at: (68:5) in file: /home/freddy/Code/libraries/nixpkgs_2/pkgs/os-specific/darwin/apple-sdk/default.nix

    67|   framework = name: deps: stdenv.mkDerivation {
    68|     name = "apple-framework-${name}";
      |     ^
    69|

trace: while evaluating the attribute 'buildInputs' of the derivation 'chunkwm-0.4.9'
at: (192:11) in file: /home/freddy/Code/libraries/nixpkgs_2/pkgs/stdenv/generic/make-derivation.nix

   191|         // (lib.optionalAttrs (!(attrs ? name) && attrs ? pname && attrs ? version)) {
   192|           name = "${attrs.pname}-${attrs.version}";
      |           ^
   193|         } // (lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version)))) {

trace: while querying the derivation named 'chunkwm-0.4.9'

Doubt this is it, have seen this more often.
