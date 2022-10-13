From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listFilesRecursive: use local function for recursion
Date: Thu, 13 Oct 2022 17:52:54 +0000
Message-ID: <195837.c1277973549@nixpkgs.nixlore.dev>
In-Reply-To: <195837@nixpkgs.nixlore.dev>
References: <195837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195837#issuecomment-1277973549
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

similar function

useful to avoid IFD by processing files in Nix

```nix
{
  # findFilesRecursive: Path -> [ Path ]
  #
  # Given a directory, return a flattened list of all files
  # that meet the criteria in options.
  #
  # Similar to the Gnu `find` command.
  #
  # Examples:
  # findFilesRecursive /some/path { name = "readme.md"; maxDepth = 2; }
  # findFilesRecursive /some/path { name = "yarn.lock"; skipDirs = [ "node_modules" ]; }

  findFilesRecursive = dir: options:
    let
      recurse = dir: depth:
        lib.flatten (lib.mapAttrsToList (name: type:
          if (options ? maxDepth && depth > options.maxDepth) then []
          else if type == "directory" then (
            if (options ? skipDirs && builtins.elem name options.skipDirs) then []
            else recurse (dir + "/${name}") (depth + 1)
          )
          else if (options ? name && name != options.name) then []
          else dir + "/${name}"
        ) (builtins.readDir dir));
    in
    recurse dir 0;
}
```
