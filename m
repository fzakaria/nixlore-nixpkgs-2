From: "cebaa" <cebaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Sun, 21 Jun 2020 22:52:45 +0000
Message-ID: <89806.c647191912@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-647191912
X-GitHub-Login: cebaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This happened while you were just starting ./result/bin/selfservice?

Yeah. I mean I set up the store beforehand with `storebrowse`, but after it's set up I just start `selfservice` and it (potentially after asking me for credentials) just outputs the assert error and then spins there forever.

> Can you remove ~/.ICAClient again and check if any daemons (like the AuthDaemon) are running (ps aux | grep citrix)? If that's the case, please kill those processes first and then run ./result/bin/selfservice again.

Sure:

```
$ pkill -fi citrix
$ pgrep -fi citrix | wc -l
0
$ rm -rf ~/.ICAClient
$ ./result/opt/citrix-icaclient/util/storebrowse -C ~/Downloads/receiverconfig.cr
$ ./result/bin/selfservice
```

results in the same error as before:

```
(.selfservice-wrapped:25094): GLib-CRITICAL **: 18:46:41.369: g_variant_new_string: assertion 'g_utf8_validate (string, -1, NULL)' failed
```
