From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zabbix: Support for 6.0
Date: Sun, 13 Nov 2022 00:27:36 +0000
Message-ID: <196451.c1312604065@nixpkgs.nixlore.dev>
In-Reply-To: <196451@nixpkgs.nixlore.dev>
References: <196451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196451#issuecomment-1312604065
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages all build fine, I'm happy to merge all that. Unfortunately update script has a couple issues. It might be a good idea to drop the update script from this PR so we can merge it right away and then a second PR to work through the update script issues.

---
```
$ nix-shell maintainers/scripts/update.nix
...
           % nix-shell maintainers/scripts/update.nix --argstr package gnome.nautilus

       to run update script for specific package, or
```
so...
```
$ nix-shell maintainers/scripts/update.nix --argstr package zabbix60.agent2                                                                                                                           
this derivation will be built:
  /nix/store/4yhcb6mlrkgxw4lf6xclc415bdbyai2f-packages.json.drv
building '/nix/store/4yhcb6mlrkgxw4lf6xclc415bdbyai2f-packages.json.drv'...

Going to be running update for following packages:
 - zabbix-agent2-6.0.9

Press Enter key to continue...

Running update for:
 - zabbix-agent2-6.0.9: UPDATING ...
 - zabbix-agent2-6.0.9: ERROR

--- SHOWING ERROR LOG FOR zabbix-agent2-6.0.9 ----------------------

these 8 paths will be fetched (9.08 MiB download, 59.91 MiB unpacked):
  /nix/store/7rhf667rkqhcljcyz9b9mrzjw1sh3qji-gettext-0.21
  /nix/store/klar7c8pcc6a35jyw8wwjjq6dfipz2pb-perl5.34.0-HTML-TagCloud-0.38
  /nix/store/l5wrs6xl99pjrrr94jwiz5a2py7b7j35-perl5.34.0-FCGI-ProcManager-0.28
  /nix/store/q5v46mf2gppaw15fz30kf7dj9swmbya1-git-2.33.1-doc
  /nix/store/qc34acwphyjjr2y5vxyz1q9vz8hrk1ik-git-2.33.1
  /nix/store/rqy6r093k446b0l45dn0pa244lap3dfm-perl5.34.0-CGI-Fast-2.15
  /nix/store/xmsxysya1dvc6xsgg3hv1sv0fz7qw81n-perl5.34.0-FCGI-0.79
  /nix/store/zl3nikgcdx0z76aq2sf0v9kc337990nx-perl5.34.0-CGI-4.51
copying path '/nix/store/q5v46mf2gppaw15fz30kf7dj9swmbya1-git-2.33.1-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/l5wrs6xl99pjrrr94jwiz5a2py7b7j35-perl5.34.0-FCGI-ProcManager-0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/klar7c8pcc6a35jyw8wwjjq6dfipz2pb-perl5.34.0-HTML-TagCloud-0.38' from 'https://cache.nixos.org'...
copying path '/nix/store/zl3nikgcdx0z76aq2sf0v9kc337990nx-perl5.34.0-CGI-4.51' from 'https://cache.nixos.org'...
copying path '/nix/store/xmsxysya1dvc6xsgg3hv1sv0fz7qw81n-perl5.34.0-FCGI-0.79' from 'https://cache.nixos.org'...
copying path '/nix/store/7rhf667rkqhcljcyz9b9mrzjw1sh3qji-gettext-0.21' from 'https://cache.nixos.org'...
copying path '/nix/store/rqy6r093k446b0l45dn0pa244lap3dfm-perl5.34.0-CGI-Fast-2.15' from 'https://cache.nixos.org'...
copying path '/nix/store/qc34acwphyjjr2y5vxyz1q9vz8hrk1ik-git-2.33.1' from 'https://cache.nixos.org'...
$ nix-instantiate --expr --strict --json --eval '
with builtins;
mapAttrs (_: attrs:
  mapAttrs (k: v:
    {
      value = v;
      pos = unsafeGetAttrPos k attrs;
    }
  ) attrs
) (
  import ./versions.nix (x: x)
)
'
warning: unknown setting 'access-tokens'
warning: unknown setting 'experimental-features'
warning: unknown setting 'warn-dirty'
error: getting status of '/home/aaron/nixpkgs/versions.nix': No such file or directory
Traceback (most recent call last):
  File "/home/aaron/nixpkgs/pkgs/servers/monitoring/zabbix/update.py", line 56, in <module>
    info = json.loads(run('nix-instantiate', '--expr', '--strict', '--json', '--eval', '''
  File "/home/aaron/nixpkgs/pkgs/servers/monitoring/zabbix/update.py", line 17, in run
    return subprocess.run(args, **kwargs)
  File "/nix/store/2c9w4p2x6x0l64fdvcmc11app7x4xran-python3-3.9.6/lib/python3.9/subprocess.py", line 528, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '('nix-instantiate', '--expr', '--strict', '--json', '--eval', '\nwith builtins;\nmapAttrs (_: attrs:\n  mapAttrs (k: v:\n    {\n      value = v;\n      pos = unsafeGetAttrPos k attrs;\n    }\n  ) attrs\n) (\n  import ./versions.nix (x: x)\n)\n')' returned non-zero exit status 1.


--- SHOWING ERROR LOG FOR zabbix-agent2-6.0.9 ----------------------
The update script for zabbix-agent2-6.0.9 failed with exit code 1
```
1. The script is interactive which probably means our bot can't run it and automatically update `zabbix` for us.
2. The script doesn't work with the instructions provided by [our manual](https://nixos.org/manual/nixpkgs/stable/#special-variables).
