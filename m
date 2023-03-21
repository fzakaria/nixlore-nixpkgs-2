From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Tue, 21 Mar 2023 02:15:58 +0000
Message-ID: <221318.rc1142832535@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137446127@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1142832535
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -44,47 +46,93 @@ buildPythonApplication rec {
> [...]
> -  ] ++ lib.optional enableSystemd systemd
> -    ++ lib.optionals enableRedis [ hiredis txredisapi ];
> +  ]
> +  # extras
> +  ++ twisted.optional-dependencies.tls;
>  
> -  nativeCheckInputs = [ mock parameterized openssl ];
> +  passthru.optional-dependencies = with python3.pkgs; {

>I would argue that applicatons that evaluate at the sbom should also take a look at the runtime environment as specified in the systemd unit, because lots of things can be injected there.

>Not sure what the use case for ad-hoc docker containers would be. So then I have matrix-synapse in docker, what now?

I am sure you understood that my examples were just that: examples of external tooling that make (fairly reasonable) assumptions. And as a counter to the strawman that "you shouldn't run synapse in a terminal anyway". And thus arguing their specific merits are beside the point.

As for the sboms: making a an sbom of a package and an sbom for a system configuration are two different things. Having to evaulate a nixos module, and extract the (collection of) relevant systemd units vs just giving it a nixpkgs drv are two entirely different things and arguing that the latter is useless is just bad faith.

>The python3.pkgs package set is only intended for libraries, not applications. The relevant part here is, that only applications can use packageOverrides to match required dependency versions.
>The only way to make the package work in the intended scenario is to modify the propagatedBuildInputs as demonstrated above, and generate a package that includes the necessary dependencies.

Why is it when the wrapping is done in systemd it's fine to put it in PYTHONPATH but when doing it in a shell script that approach suddenly doesn't work? Am I missing something important here?

>That may be true for plain nixpkgs use, but hard disagree for NixOS use. The runtime environment will often make or break an application.

We're discussing a package in nixpkgs, and how to control its runtime environment/dependencies. Just because this package also has a NixOS service does not mean we should just hose all other consumers.

> How do you define core functionality?

`postgres`, `systemd`, `url-preview`, `redis` (workers), `cache-memory`, `user-search`

Im unsure about `jwt` I think that might(!) be involved in some widget auth stuff, but I'm not sure how.

In the (nearmatrix time) future also `oidc` as that will be the only way to autheticate with synapse.

>Where would you draw the line between plugins that are supposed to be part of said package and which aren't? Also, enable* flags to toggle some behavior (especially things you don't want to ship by default) are hard to discover.

I'd be in favor of dropping the `enableSystemd` and `enableRedis` flags.

As for the wrapper package I don't really care how it's done as long as it has reasonable defaults (like the set above).

If the rest of the dependencies are only a few megabytes I'd probably just add them as well to simplify the package.

There's not exactly a thriving ecosystem of plugins so it's not really a problem.

[modules](https://matrix-org.github.io/synapse/latest/modules/index.html) however would also need to be considered...

>looking at the changes here this should still be the case

Only in the NixOS service. The package `matrix-synapse` would have no reason to keep existing.

You could just move the entire package to a let block at top of the module and it'd be more accurate. (well, other than breaking overlays).

>Also, enable* flags to toggle some behavior (especially things you don't want to ship by default) are hard to discover

They are, but I'd argue this incantation:
`pkgs.matrix-synapse.overridePythonAttrs (oldAttrs: { propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ (with oldAttrs.passthru.optional-dependencies; [ postgres systemd url-preview user-search redis cache-memory oidc ]); })"`
is even harder. (Wtf it can flatten a list of lists?)
