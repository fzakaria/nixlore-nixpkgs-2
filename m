From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Fri, 17 Feb 2023 10:45:11 +0000
Message-ID: <102962.c1434458847@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-1434458847
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've also hit this issue. 

The following output (within the Docker container based on the Docker image built using dockerTools.streamLayeredImage) is not what I expected:

![image](https://user-images.githubusercontent.com/618853/219622107-a6128ac3-2f9c-4f8a-9ced-af92e8493a2a.png)

The image above shows that `pg_config --sharedir` produces different results than `/nix/store/mfz2gnl52mn29darb821w1wfmzf3apcf-postgresql-and-plugins-12.13/bin/pg_config --sharedir`, even though they are the same file. So `pg_config` gets confused. 

I think this leads to the reason why I can't load postgres extensions/plugins that have been specified using `postgres.withPackages`:

```nix
  proj_postgresql = prev.postgresql_12.withPackages (ps: [
    ps.pgtap
  ]);
```

![image](https://user-images.githubusercontent.com/618853/219656396-4525b8b8-932d-40ad-b310-7daac610bb9c.png)

One workaround that enabled me to successfully load postgres extensions, is to use `pkgs.writeShellApplication` (that essentially forces the `PATH` to contain explicit references to the `runtimeInputs`), and to set that script as my Docker entrypoint:

```nix
    postgresStart = pkgs.writeShellApplication {
      name = "postgres-start";
      runtimeInputs = [ 
        dockerEntrypoint
        myPostgresWithPackages
      ];
      text = ''
      exec docker-entrypoint.sh postgres \
        -c config_file="$POSTGRES_CONF"
      '';
    };
```

This workaround is suboptimal, but gets the job done. 

After some testing I found a workaround that is more robust. By explicitly setting the `PATH` in the `streamLayeredImage` Env list to match the contents, I get the results I was expecting:

```nix
Env = [
  "PATH=${pkgs.lib.makeBinPath contents}:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
];
```

![image](https://user-images.githubusercontent.com/618853/219753150-5ff9bde6-fa75-4ba5-8c9f-ce9dc122d0e3.png)


@roberth Just to be clear, is the recommended workaround not to use streamLayeredImage (but something like buildImage - where I also got burnt previously #94636)? Or is the workaround to continue using streamLayeredImage, but not to specify the dependencies using `contents`, but some other method? Maybe this https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-755246646 or this https://github.com/NixOS/nixpkgs/pull/179801
