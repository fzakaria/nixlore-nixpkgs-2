From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken genJqSecretsReplacementSnippet for jq 1.7
Date: Mon, 02 Oct 2023 11:24:21 +0000
Message-ID: <257932.c1742840101@nixpkgs.nixlore.dev>
In-Reply-To: <257932@nixpkgs.nixlore.dev>
References: <257932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257932#issuecomment-1742840101
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context this is whaat mine looked like and what this patch fixed
```
[silver@glados:~]$ cat /nix/store/3djzcfv668chndgcqqf9k0aj504qsdfc-gitlab-workhorse-pre-start
#!/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash
set -o errexit -o pipefail -o nounset
shopt -s dotglob nullglob inherit_errexit

if [[ -h '/var/gitlab/state/config/gitlab-workhorse.json' ]]; then
  rm '/var/gitlab/state/config/gitlab-workhorse.json'
fi

inherit_errexit_enabled=0
shopt -pq inherit_errexit && inherit_errexit_enabled=1
shopt -s inherit_errexit

/nix/store/3lwrcxnxvfskh7m98fq0n5kqj2001ci7-jq-1.7-bin/bin/jq >'/var/gitlab/state/config/gitlab-workhorse.json' '' <<'EOF'
{}
EOF
(( ! $inherit_errexit_enabled )) && shopt -u inherit_errexit


json2toml "/var/gitlab/state/config/gitlab-workhorse.json" "/var/gitlab/state/config/gitlab-workhorse.toml"
rm "/var/gitlab/state/config/gitlab-workhorse.json"

```
