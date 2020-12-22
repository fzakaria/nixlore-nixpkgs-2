From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Tue, 22 Dec 2020 04:20:08 +0000
Message-ID: <107302.c749329134@nixpkgs.nixlore.dev>
In-Reply-To: <107302@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#issuecomment-749329134
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Git's case it's a matter of running `git-something` from `$PATH` when `git something` is invoked:

```
$ echo -e "#!""$(which bash)\necho howdy" | sudo tee /usr/local/bin/git-ivan && sudo chmod +x /usr/local/bin/git-ivan
#!/Users/ivan/.nix-profile/bin/bash
echo howdy
```

```
$ git ivan
howdy
```

With Docker it tries to look up the binary in the list of hardcoded (+configured) paths:

* https://github.com/docker/docker-ce/blob/master/components/cli/cli-plugins/manager/manager_unix.go#L5-L8

And `$HOME/.nix-profile/libexec/docker/cli-plugins` is not in this list.
