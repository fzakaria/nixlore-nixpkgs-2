From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 19:29:49 +0000
Message-ID: <242681.c1636322994@nixpkgs.nixlore.dev>
In-Reply-To: <242681@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#issuecomment-1636322994
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a gi-crystal source patch, it's almost usable in nix. (Warning: build is broken on this commit) https://github.com/NixOS/nixpkgs/pull/242681/commits/99939f5b63e397174909effd3025cd98472a3295
I added symlink check in `find_bindings` function, now `gi-crystal` can find `binding.yml` files in symlinked dirs.
```
Dir.glob(File.join(current_directory, "**/*")).each do |path|
    if File.symlink?(path)
      bindings += find_bindings_yml(path)
    end
end
```
Another fix is to set project dir outside of gi-crystal binary. Just set `project_dir` to current working directory.
```
current_directory = Dir.current
```
Now we can call gi-crystal binary and generate bindings easily without copying. But there is one problem. `gi-crystal` `require` paths is hard-coded in sources.
`require {{ "gi-crystal/src/auto/#{namespace.underscore.id}-#{version.id}/#{namespace.underscore.id}" }}`
This means, that bindings must be placed in `lib/gi-crystal/src/auto` directory. But all dependencies is a separated derivations, `gi-crystal` folder is read-only. That's why we get
```
Unhandled exception: Unable to create directory: '/build/source/lib/gi-crystal/src/auto/pango-1.0': Permission denied (File::AccessDeniedError)
```
and now i'm stuck at this point.
I can't patch this because this dependency was collected by `shards.nix` in a separated derivation.
