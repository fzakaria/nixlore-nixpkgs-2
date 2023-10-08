From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: add {Allow,Deny}{Users,Groups} settings
Date: Sun, 08 Oct 2023 21:30:45 +0000
Message-ID: <227442.c1752167128@nixpkgs.nixlore.dev>
In-Reply-To: <227442@nixpkgs.nixlore.dev>
References: <227442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227442#issuecomment-1752167128
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@christoph-heiss instead of using `apply`, which as far as i can recall has some problems associated with it the way you are using it - correct me if i'm wrong please, what do you think about taking care of this file format issue in a more general way, like so?

```
  settingsFormat = { ... }:
  let
    # reports boolean as yes / no
    mkValueStringSshd = with lib; v:
      if isInt           v then toString v
      else if isString   v then v
      else if true  ==   v then "yes"
      else if false ==   v then "no"
      else throw "unsupported type ${builtins.typeOf v}: ${(lib.generators.toPretty {}) v}";

    base = pkgs.formats.keyValue {
      listsAsDuplicateKeys = true;
      mkKeyValue = lib.generators.mkKeyValueDefault { mkValueString = mkValueStringSshd; } " ";
    };
  in
  {
    type = base.type;

    generate = name: value:
      let
        transformedValue = mapAttrs (key: val:
          if isList val then
            if
              key == "Ciphers" ||
              key == "KexAlgorithms" ||
              key == "Macs"
            then
              concatStringsSep "," val
            else if
              key == "AllowGroups" ||
              key == "AllowUsers" ||
              key == "DenyGroups" ||
              key == "DenyUsers" ||
              key == "AuthorizedKeysFile"
            then
              concatStringsSep " " val
            else
              val
          else
            val
        ) (filterAttrs (_: v: v != null) value);
      in base.generate name transformedValue;
  };
```

the above encapsulates all of the quirky behaviour involved in coercing `sshd_config` to render properly in one spot instead of speckled throughout the module

thoughts?

cc @infinisil because of https://github.com/NixOS/nixpkgs/pull/215397#issuecomment-1751656301
