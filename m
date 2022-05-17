From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Tue, 17 May 2022 20:03:14 +0000
Message-ID: <172032.rc875215685@nixpkgs.nixlore.dev>
In-Reply-To: <172032.rc870162923@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.rc870162923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r875215685
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -39,6 +39,7 @@ lib.makeExtensible (self: {
>        hash = "sha256-yWwxYSzSSmx2UfCn0EBH23hQGZKSRn/c8ryvxLUeHdM=";
>      };
>      pluginOverrides = {
> +      # unstable has a new plugin, so we register it here.

A plugin has attrs. The attrs are `enable`, `propagatedBuildInputs`, and `wrapperBins`. If you do not specify an attr for a plugin, a default value will be given. The default value for `enable` is `!disableAllPlugins`.

If you do `pluginOverrides = { foo = { }; }` that will end up in the list of all plugins as:
```
{
  # ...
  foo = {
    enable = !disableAllPlugins;
    propagatedBuildInputs = [];
    wrapperBins = [];
  };
  # ...
}
```

The default value of `!disableAllPlugins` is `false`, so nothing being changed, `foo` will be enabled.

If you, for example, wanted to enable _only_ the fetchart plugin, you could do this:
```Nix
beets.override {
  disableAllPlugins = true;
  pluginOverrides.fetchart.enable = true;
};
```

Because you will override the `enable` value of `fetchart` from `!disableAllPlugins` to `true`.

IOW: Setting to `true` just makes it disobey `disableAllPlugins` and force-enables it.
