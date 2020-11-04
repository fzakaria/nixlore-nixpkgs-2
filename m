From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-language-server: init at 0.48.1
Date: Wed, 04 Nov 2020 00:06:29 +0000
Message-ID: <102664.c721439315@nixpkgs.nixlore.dev>
In-Reply-To: <102664@nixpkgs.nixlore.dev>
References: <102664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102664#issuecomment-721439315
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So maybe someone else wants to add themselves to the maintainers list?

Feel free to add me, I wasn't really sure if gvls or vala-language-server was going to be defacto or something (like will Code use this one day).
You can also add the following to the expression to get semi-automatic updates
```
passthru = {
  updateScript = nix-update-script {
    attrPath = pname;
  };
}
```

and you can run
```
nix-shell maintainers/scripts/update.nix --argstr maintainer andreasfelix  --argstr commit true
```

and it will make a commit for you if there's a change upstream. See also https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-attributes `passthru.updateScript`
