From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 11 Jan 2021 03:48:04 +0000
Message-ID: <102547.c757609862@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-757609862
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a subpar generation function that generally works for everything except `objects` (though you can see the subpar attempt). Not even sure how the language is even structured, so the quoting is left for the user to add.

```nix
  mkSPAValueString = v:
    if      builtins.isList       v then "[${lib.concatMapStringsSep " " mkSPAValueString v}]"
    else if lib.types.attrs.check v then
      "{${lib.concatStringsSep " " (mkSPAKeyValue { _SPA_DUP = v._type or "" == "_SPA_DUP"; } v)}}"
    else lib.generators.mkValueStringDefault {} v;

  mkSPAKeyValue = { _SPA_DUP ? false }: attrs: map (def: def.content) (lib.sortProperties
    (lib.mapAttrsToList
      (k: v:
      let
        keyValue = v': "${lib.escape ["="] k} = ${mkSPAValueString (v'._content or v')}";
      in lib.mkOrder (v._priority or 1000)
        (if _SPA_DUP
        then lib.concatMapStringsSep " " keyValue (v._content or [])
        else keyValue v))
      attrs));

  toSPAJSON = attrs: lib.concatStringsSep "\n" (mkSPAKeyValue {} attrs);
```
