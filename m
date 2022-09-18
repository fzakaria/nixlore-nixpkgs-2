From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme.certs fails to renew certs if email has changed.
Date: Sun, 18 Sep 2022 23:48:18 +0000
Message-ID: <190493.c1250413680@nixpkgs.nixlore.dev>
In-Reply-To: <190493@nixpkgs.nixlore.dev>
References: <190493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190493#issuecomment-1250413680
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks for the bug report. I've not been able to reproduce this. I [created a test](https://github.com/m1cr0man/nixpkgs/commit/d628af463ad24a7e2fe0ed1380bbaec58a4ad97a#diff-6c35ab23c4eabfad5626d09cace05b501531016ec4a1509a33874fab651014f6) to force renewal (using validMinDays) and an email change, and the module correctly identifies the change in account details and performs a "run" rather than a "renew", which in turn registers the new account.

The account change detection happens above where you pointed out in your example fix - [a hash is generated](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.nix#L14) out of the account related options and used to create a [unique folder](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.nix#L163) for those credentials.

Example output from the tests (abbreviated):
```
webserver: must succeed: /run/current-system/specialisation/general/bin/switch-to-configuration test
...
webserver # [   17.426560] acme-http.example.test-start[1080]: ACCOUNT HASH d590213ed52603e9128d
webserver # [   17.427820] acme-http.example.test-start[1080]: + cmp -s domainhash.txt certificates/domainhash.txt
webserver # [   17.439019] acme-http.example.test-start[1080]: + lego --accept-tos --path . -d http.example.test --email hostmaster@example.test --key-type ec256 --http --http.port :80 --server https://acme.test/dir run
webserver # [   18.116908] acme-http.example.test-start[1082]: 2022/09/18 23:16:55 No key found for account hostmaster@example.test. Generating a P256 key.
...
webserver: must succeed: /tmp/specialisation/changeemail/bin/switch-to-configuration test
...
webserver # [   26.983815] acme-http.example.test-start[1271]: ACCOUNT HASH 87b7f452d88c005a1ce0
webserver # [   26.985088] acme-http.example.test-start[1271]: + cmp -s domainhash.txt certificates/domainhash.txt
webserver # [   26.989416] acme-http.example.test-start[1273]: ++ ls -1 accounts
webserver # [   26.996994] acme-http.example.test-start[1271]: + '[' -e certificates/http.example.test.key -a -e certificates/http.example.test.crt -a -n '' ']'
webserver # [   26.999384] acme-http.example.test-start[1271]: + lego --accept-tos --path . -d http.example.test --email admin@example.test --key-type ec256 --http --http.port :80 --server https://acme.test/dir run
webserver # [   27.014819] acme-http.example.test-start[1274]: 2022/09/18 23:17:04 No key found for account admin@example.test. Generating a P256 key.
```

As you can see, it correctly detects the change of email address.

What I will say is, in brainstorming possible failure points here, checking if the accounts folder is empty may not be sufficient. I'm going to upgrade it to check if a key file exists for the configured email address. I don't want to get more sophisticated than that (e.g. checking the key type, checking acmeServer) in Bash because the service script is already so complex. It should do to cover your issue.
