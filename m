From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 15 Feb 2021 22:06:59 +0000
Message-ID: <112477.c779468695@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-779468695
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What about letting the user define their runtime.exs file, and then just patching the env.sh.exs file in the end.
> > Since env.sh.exs is actually just a shell file, it would just be a matter of concatenating export VAR="my_value" at the end of it.
>
> What do you mean by user? Do you mean the package maintainer, or nixos module maintainer?
>
> If we want to go through with the RFC42-style module, I think it would be best to patch `runtime.exs` directly, instead of going through environment variables, which was a possibility I hadn't considered, thanks!
>
> If we want to go through with runtime variables, though, I would personally use `systemd.services.<service>.environment` or `systemd.services.<service>.serviceConfig.EnvironmentFile` for secrets.
>
> > I personally only use runtime env vars for secret stuff, however I'm concerned about the experience for people starting a new phoenix project. I don't know why, but the phoenix default is to have DATABASE_URL as a compile time dependency. I was thinking to add compileEnvVars and just inject that in the preConfigure hook if people need.
>
> Do you mean that the `DATABASE_URL` is used at compile time by Phoenix, and cannot be changed at runtime? From my understanding, this is against the official [library guidelines](https://hexdocs.pm/elixir/master/library-guidelines.html#avoid-compile-time-application-configuration), but it is still possible. From my experience with Mobilizon, I managed to change the Ecto database hostname without issues. But if you want to change a variable at build time, a package manager can easily do:
>
> ```nix
> { ... }:
> 
> buildMix {
>   # ...
>   DATABASE_URL = "...";
> }
> ```
>
> > When you mean mix release.init done by upstream, we mean the end user right?
>
> I meant the software developers (as in the Mobilizon devs). But as you said, it is not necessary, one less thing to worry about ^^
>
> > Maybe we can add a check for those files on build to make sure they are there
>
> I think there is no need for that, if they are not there, `mix release` will create them from a template, and we can specify environment variables through systemd, of other means (for example, direnv, or just plain `export` when we are not using a nixos module).
>
> > If you don't set this variable and try to run your release, it should throw an error regarding a not writable path. I'm not sure why you didn't get an error.
>
> Thanks for the clarification, it helped.
>
> It seems `RELEASE_TMP` is only used when we are starting the application using "daemon" or "daemon_iex", or using "eval" with `RUNTIME_CONFIG=true` is set in the `sys.config` file (whatever that means). For comparison, I have `RUNTIME_CONFIG=false` in my Mobilizon build. I don't think it is a blocker if we just want NixOS modules, but this can definitely be annoying for development. But I think this can easily be fixed by making a wrapper.
>
> > PPS: out of curiosity, did you use the yarn2nix tool? I'm wondering how well it works, if it works well, I was thinking we could add some documentation about it too.
>
> I did try to use it, but the "resolutions" feature of `package.json` doesn't seem to be implemented, so it fails to build for Mobilizon.
>
> > I don't think anybody is going to run their release raw.
>
> I just did, to test out things ^^
>
> I can also see it being useful for development.
>
> > Here is an early draft, just putting it here for discussion
> > with an example service of $name
>
> I think your systemd service looks good. Here is some small nitpicks:
>
> ```nix
> {
>   systemd.services.${name} = {
>     description = "My super service";
>     wantedBy = [ "multi-user.target" ];
>     after = [ "network-online.target" ];
>     requires = [ "network-online.target" ];
>     # Raw systemd service options inside serviceConfig
>     serviceConfig = {
>       ExecStart = "${pkgs.${name}}/bin/${name} start";
>       # Encouraging people of having a nice set of privacy defaults,
>       # but might not be applicable everywhere.
>       # Best if it used the software developers upstream.
>       DynamicUser = true;
>       StateDirectory = "${name}";
>       # Implied by DynamicUser, but just to emphasize due to RELEASE_TMP
>       PrivateTmp = true;
>       EnvironmentFile = "/path/to/my/secrets.env";
>       # I am not sure about the Restart and ExecReload options,
>       # does sending a SIGHUP signal does something to the Erlang VM?
>     };
>     # Using the nixos declarative way
>     environment = {
>       # Set to "/tmp", made private by systemd, although not necessary here
>       # Maybe this should be in buildMix, set in the wrapper
>       RELEASE_TMP = "/tmp";
>       # Maybe an example for the StateDirectory?
>       MY_DATA_DIR = "/var/lib/${name}";
>     };
>   };
> }
> ```
>
> Sorry for the long message, and thanks again!

Thanks for all the suggestions. I need a couple of days before I can come back to this. I'll reply soon.
