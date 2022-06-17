From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: most plugins not working
Date: Fri, 17 Jun 2022 13:33:55 +0000
Message-ID: <177926.c1158877256@nixpkgs.nixlore.dev>
In-Reply-To: <177926@nixpkgs.nixlore.dev>
References: <177926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177926#issuecomment-1158877256
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue (at least with the python plugin) seems to be that the bash header in the file `/nix/store/wzq6fzxc2s5rpcw1kfcgq1fim9zrbnq0-netdata-1.34.1/libexec/netdata/plugins.d/python.d.plugin` doesn't find a python executable:

```bash
#!/usr/bin/env bash
'''':;
pybinary=$(which python3 || which python || which python2)
filtered=()
for arg in "$@"
do
    case $arg in
        -p*) pybinary=${arg:2}
              shift 1          ;;
        *)  filtered+=("$arg") ;;
    esac
done
if [ "$pybinary" = "" ]
then
    echo "ERROR python IS NOT AVAILABLE IN THIS SYSTEM"
    exit 1
fi
exec "$pybinary"  "$0" "${filtered[@]}" # '''
```
(the relevant line is `pybinary=$(which python3 || which python || which python2)`)

However, I've tried replacing it with `pybinary="${python3}/bin/python3"`, by adding another `substituteInPlace` for `collectors/python.d.plugin/python.d.plugin.in` in the `preConfigure` hook, without it making a difference. Maybe I'm substituting the wrong file?

The `node.d.plugin` seems to have a similar problem, that it's respective runtime is missing from the path.
The `perf.plugin` and`freeipmi.plugin` plugins are outright missing when I try to edit them in a text editor.
