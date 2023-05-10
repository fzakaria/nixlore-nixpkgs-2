From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnote: init at v44.0
Date: Wed, 10 May 2023 21:20:31 +0000
Message-ID: <230423.c1542824136@nixpkgs.nixlore.dev>
In-Reply-To: <230423@nixpkgs.nixlore.dev>
References: <230423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230423#issuecomment-1542824136
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is `docbook_xsl` used here? `grep -inr 'docbook'` does not return anything, I would expect docbook stuff like

You're right. I'll removed the unused dependency

> Why 43.2 instead of 44.0? I know 43.2 is tagged later than 44.0 but they are maintained on different branches and 44.0 should be the latest.

This was an error on my part. I might have missed v44.0. Will change accordingly

> And a small nit, do you mind also adding an update script? We do mass GNOME updates in this way `nix-shell maintainers/scripts/update.nix --arg predicate '(path: pkg: pkg.updateScript.name or null == "gnome-update-script")' --argstr keep-going true --argstr commit true --argstr max-workers 3` so the package will be taken care.
> 
> ```
>   passthru = {
>     updateScript = gnome.updateScript {
>       packageName = pname;
>     };
>   };
> ```

Thanks. A question before i push my changes, should I also move `gnote` to `pkgs/desktops/gnome/apps` and the `callPackage` to gnome's default.nix?
