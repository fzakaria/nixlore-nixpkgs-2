From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listFilesRecursive: use local function for recursion
Date: Fri, 14 Oct 2022 09:53:56 +0000
Message-ID: <195837.c1278774437@nixpkgs.nixlore.dev>
In-Reply-To: <195837@nixpkgs.nixlore.dev>
References: <195837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195837#issuecomment-1278774437
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also useful ...

```nix
{

  # Get the relative file path of an absolute Nix store path.
  #
  # Example:
  #   storePath: /nix/store/x0klxz8xmxfz0x0pmi3d4c6kr11iwicc-source/build/npm/gyp/yarn.lock
  #   result: build/npm/gyp/yarn.lock

  getRelativeStorePath = storePath: (
    builtins.concatStringsSep "/" (lib.lists.drop 2 (
      lib.splitString "/" (removePrefixCheck builtins.storeDir storePath)
    ))
  );



  removePrefixCheck = prefix: str: (
    assert !(lib.hasPrefix prefix str) ->
      throw "removePrefixCheck: prefix '${prefix}' is missing in string '${str}'";
    lib.removePrefix prefix str
  );

}
```
