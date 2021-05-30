From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Sun, 30 May 2021 08:47:38 +0000
Message-ID: <119049.c850964693@nixpkgs.nixlore.dev>
In-Reply-To: <119049@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#issuecomment-850964693
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada that's my bad, I was planning an answering, but then this went over my head. Thanks for linking the example usage code, though!

@Infinisil One consideration that I have with this design, is that I found no way of fetching the type of the submodule from the user point of view. By that, I mean that an end-user currently have to do this:

```nix
{ pkgs, ... }:

{
  services.mobilizon = with (pkgs.formats.elixirConf { }).lib; {
    enable = true;
    settings = {
      ":mobilizon" = {
        "Mobilizon.Service.ResourceProviders" = {
          types = {
            pad = mkAtom ":etherpad";
            calc = mkAtom ":ethercalc";
            visio = mkAtom ":jitsi";
          };
      };
      # ...
    };
  };
}
```

This doesn't matter much here, as long as this is documented, because the `elixirConf` format library of function does not use any of the argument of the format. But I think I'd prefer a design like this:

```nix
{
  # Achievable through a read-only setting
  services.mobilizon = with config.services.settingsFormat.lib; { };
  # Or
  services.mobilizon = with (lib.submoduleFormat config.services.settings).lib; { };
}
```
