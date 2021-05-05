From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/jenkins: add `withCli` option
Date: Wed, 05 May 2021 17:05:48 +0000
Message-ID: <121756.c832860107@nixpkgs.nixlore.dev>
In-Reply-To: <121756@nixpkgs.nixlore.dev>
References: <121756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121756#issuecomment-832860107
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://www.jenkins.io/doc/book/managing/cli/#using-the-client you
can set the `JENKINS_URL` environment variable, which means you would not need to `-s` parameter anymore.

You could, for example place this variable into the global environment like so:
```nix
environment.variables = {
      JENKINS_URL = jenkinsUrl;
};
```

This way, other Jenkins tools (whatever those might be) also work out-of-the-box.

You can get rid of the construction of your cli wrapper by making a custom package like this:
```nix
environment.systemPackages = [
     # ...
] ++ optionals cfg.withCli [
    # construct a wrapper jenkins-cli
    (pkgs.writeShellScriptBin "jenkins-cli" ''
        exec ${pkgs.jdk11}/bin/java -jar ${cfg.home}/jenkins-cli.jar "\$@"
    '')
];
```
This has the slight advantage, that the script cannot be modified by the jenkins user (by accident).
