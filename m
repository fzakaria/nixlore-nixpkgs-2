From: "bryandatanerds" <bryandatanerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] nixUnstable: pre20200721_ff314f1 -> pre20200829_f156513, hydra-unstable: 2020-08-04 -> 2020-09-02
Date: Thu, 17 Sep 2020 20:53:42 +0000
Message-ID: <97049.c694494248@nixpkgs.nixlore.dev>
In-Reply-To: <97049@nixpkgs.nixlore.dev>
References: <97049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97049#issuecomment-694494248
X-GitHub-Login: bryandatanerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone else having problems with declarative jobsets with this new version of hydra-unstable that just hit the nixos-20.03 channel?  My configuration was working before but now it can't evaluate `.jobsets`:

    Sep 17 13:43:47 localhost hydra-evaluator[7903]: starting evaluation of jobset ‘myproject:.jobsets’ (last checked 300 s ago)
    Sep 17 13:43:48 localhost hydra-evaluator[7903]: ERROR: failed to process declarative jobset myproject:keepnr, Can't use string ("10") as a HASH ref while "strict refs" in use at /nix/store/5j0w87rbwfjjwfq8shn5ky3lhg107pil-hydra-2020-09-02/libexec/hydra/lib/Hydra/Helper/AddBuilds.pm line 48.
    Sep 17 13:43:48 localhost hydra-evaluator[7903]: ERROR: failed to process declarative jobset myproject:checkinterval, Can't use string ("300") as a HASH ref while "strict refs" in use at /nix/store/5j0w87rbwfjjwfq8shn5ky3lhg107pil-hydra-2020-09-02/libexec/hydra/lib/Hydra/Helper/AddBuilds.pm line 48.
    Sep 17 13:43:48 localhost hydra-evaluator[7903]: ERROR: failed to process declarative jobset myproject:emailoverride, Can't use string ("") as a HASH ref while "strict refs" in use at /nix/store/5j0w87rbwfjjwfq8shn5ky3lhg107pil-hydra-2020-09-02/libexec/hydra/lib/Hydra/Helper/AddBuilds.pm line 48.
    Sep 17 13:43:48 localhost hydra-evaluator[7903]: ERROR: failed to process declarative jobset myproject:nixexprinput, Can't use string ("myrepo") as a HASH ref while "strict refs" in use at /nix/store/5j0w87rbwfjjwfq8shn5ky3lhg107pil-hydra-2020-09-02/libexec/hydra/lib/Hydra/Helper/AddBuilds.pm line 48.
    Sep 17 13:43:48 localhost hydra-evaluator[7903]: ERROR: failed to process declarative jobset myproject:nixexprpath, Can't use string ("nix/hydra/myproject-jobsets.nix") as a HASH ref while "strict refs" in use at /nix/store/5j0w87rbwfjjwfq8shn5ky3lhg107pil-hydra-2020-09-02/libexec/hydra/lib/Hydra/Helper/AddBuilds.pm line 48.
    Sep 17 13:43:48 localhost hydra-evaluator[7903]: ERROR: failed to process declarative jobset myproject:inputs, DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR:  null value in column "emailoverride" violates not-null constraint
    ...

My config is nothing special:

    {
        "enabled": 1,
        "hidden": false,
        "description": "My jobsets",
        "nixexprinput": "myrepo",
        "nixexprpath": "nix/hydra/myproject-jobsets.nix",
        "checkinterval": 300,
        "schedulingshares": 100,
        "enableemail": false,
        "emailoverride": "",
        "keepnr": 10,
        "inputs": {
            "nixpkgs": {
                "type": "git",
                "value": "https://github.com/NixOS/nixpkgs-channels.git nixos-20.03",
                "emailresponsible": false
            },
            "devops": {
                "type": "git",
                "value": "ssh://git@github.com/.../myproject.git master",
                "emailresponsible": false
            }
        }
    }
