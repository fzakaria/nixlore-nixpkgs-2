From: "brotherdust" <brotherdust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken genJqSecretsReplacementSnippet for jq 1.7
Date: Mon, 02 Oct 2023 22:03:17 +0000
Message-ID: <257932.c1743833642@nixpkgs.nixlore.dev>
In-Reply-To: <257932@nixpkgs.nixlore.dev>
References: <257932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257932#issuecomment-1743833642
X-GitHub-Login: brotherdust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tested by importing `nixpkgs/master`, targeting the hash of your merge into `master`into my system flake and using it as an overlay for that specific part of the library. Here's my `/etc/nixos/flake.nix`
>
> @brotherdust Could you post the whole generated script from `/nix/store/nfh5j83i96wqzsf1zzbm4ls7x3hni009-gitlab-config` ? Maybe just redact it enough to be useful.
>
> I suspect that this might be a different issue because the code here is not the same as the one this PR is fixing.

Of course! Here you go!
```
#!/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash
set -o errexit -o pipefail -o nounset
shopt -s inherit_errexit

umask u=rwx,g=rx,o=

cp -f /nix/store/0sv3x4rvcnscp262c3q461cl0l4p9sg3-gitlab-16.3.4/share/gitlab/VERSION /var/gitlab/state/VERSION
rm -rf /var/gitlab/state/db/*
rm -f /var/gitlab/state/lib
find '/var/gitlab/state/config/' -maxdepth 1 -mindepth 1 -type d -execdir rm -rf {} \;
cp -rf --no-preserve=mode /nix/store/0sv3x4rvcnscp262c3q461cl0l4p9sg3-gitlab-16.3.4/share/gitlab/config.dist/* /var/gitlab/state/config
cp -rf --no-preserve=mode /nix/store/0sv3x4rvcnscp262c3q461cl0l4p9sg3-gitlab-16.3.4/share/gitlab/db/* /var/gitlab/state/db
ln -sf /nix/store/4g6bbjnnz9s5q8dj161c88j7s87nxqkq-extra-gitlab.rb /var/gitlab/state/config/initializers/extra-gitlab.rb
ln -sf /nix/store/35f8whjwr1k1yg8ri0hy34gp3hqmvrzp-cable.yml /var/gitlab/state/config/cable.yml
ln -sf /nix/store/ng6mnwjihiifxff7di8xrjxmbs355vy7-resque.yml /var/gitlab/state/config/resque.yml

/nix/store/ghwnpqsahqn8mkl1pzasmksw4blhlq91-gitlab-shell-14.26.0/bin/install



(
  umask u=rwx,g=,o=

  openssl rand -hex 32 > /var/gitlab/state/gitlab_shell_secret


  rm -f '/var/gitlab/state/config/database.yml'

  db_password="$(<'/var/keys/gitlab/db_password')"
export db_password

if [[ -z "$db_password" ]]; then
  >&2 echo "Database password was an empty string!"
  exit 1
fi

jq </nix/store/9h3f7f38m4lhs1w92337mlyxw3jx20i7-database.yml \
   '.production.main.password = $ENV.db_password' \
   >'/var/gitlab/state/config/database.yml'


  if [[ -h '/var/gitlab/state/config/gitlab.yml' ]]; then
  rm '/var/gitlab/state/config/gitlab.yml'
fi

inherit_errexit_enabled=0
shopt -pq inherit_errexit && inherit_errexit_enabled=1
shopt -s inherit_errexit

/nix/store/3lwrcxnxvfskh7m98fq0n5kqj2001ci7-jq-1.7-bin/bin/jq >'/var/gitlab/state/config/gitlab.yml' '' <<'EOF'
{"production":{"artifacts":{"enabled":true},"backup":{"gitaly_backup_path":"/nix/store/45nsqxmwa96iybsnc4b7a4r8wlsp2v5g-gitaly-16.3.4/bin/gitaly-backup","keep_time":0,"path":"/var/gitlab/state/backup"},"cron_jobs":{},"elasticsearch":{"indexer_path":"/nix/store/h1pi3k2vmh7vx1g247g93qd94slx5955-gitlab-elasticsearch-indexer-4.3.8/bin/gitlab-elasticsearch-indexer"},"extra":{},"git":{"bin_path":"git"},"gitaly":{"client_path":"/nix/store/45nsqxmwa96iybsnc4b7a4r8wlsp2v5g-gitaly-16.3.4/bin"},"gitlab":{"default_projects_features":{"builds":true,"container_registry":true,"issues":true,"merge_requests":true,"snippets":true,"wiki":true},"default_theme":2,"email_display_name":"GitLab","email_enabled":true,"email_reply_to":"noreply@localhost","host":"10.14.252.253","https":true,"port":443,"user":"gitlab"},"gitlab_ci":{"builds_path":"/var/gitlab/state/builds"},"gitlab_kas":{"secret_file":"/var/gitlab/state/.gitlab_kas_secret"},"gitlab_shell":{"hooks_path":"/var/gitlab/state/shell/hooks","path":"/nix/store/ghwnpqsahqn8mkl1pzasmksw4blhlq91-gitlab-shell-14.26.0","receive_pack":true,"secret_file":"/var/gitlab/state/gitlab_shell_secret","upload_pack":true},"gravatar":{"enabled":true},"ldap":{"enabled":false},"lfs":{"enabled":true},"monitoring":{"ip_whitelist":["127.0.0.0/8","::1/128"],"sidekiq_exporter":{"address":"localhost","enable":true,"port":3807}},"omniauth":{"enabled":false},"pages":{},"registry":{},"repositories":{"storages":{"default":{"gitaly_address":"unix:/var/gitlab/state/tmp/sockets/gitaly.socket","path":"/var/gitlab/state/repositories"}}},"shared":{"path":"/var/gitlab/state/shared"},"uploads":{"storage_path":"/var/gitlab/state"},"workhorse":{"secret_file":"/var/gitlab/state/.gitlab_workhorse_secret"}}}
EOF
(( ! $inherit_errexit_enabled )) && shopt -u inherit_errexit


  rm -f '/var/gitlab/state/config/secrets.yml'

  secret="$(<'/var/keys/gitlab/secret')"
  db="$(<'/var/keys/gitlab/db')"
  otp="$(<'/var/keys/gitlab/otp')"
  jws="$(<'/var/keys/gitlab/jws')"
  export secret db otp jws
  jq -n '{production: {secret_key_base: $ENV.secret,
          otp_key_base: $ENV.otp,
          db_key_base: $ENV.db,
          openid_connect_signing_key: $ENV.jws}}' \
     > '/var/gitlab/state/config/secrets.yml'
)

# We remove potentially broken links to old gitlab-shell versions
rm -Rf /var/gitlab/state/repositories/**/*.git/hooks

git config --global core.autocrlf "input"
```
