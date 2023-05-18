From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Thu, 18 May 2023 18:22:34 +0000
Message-ID: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since #226088, I'm getting long timeouts on my deployments with:
```
mai 18 19:33:04 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:05 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:06 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:07 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:08 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:09 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:10 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:11 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:12 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:13 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:14 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:15 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:16 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:17 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:18 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:19 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:20 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:21 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:22 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:23 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:24 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:25 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:26 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:27 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:28 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:29 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:30 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:31 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:32 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:33 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:34 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:35 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:36 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:37 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:38 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:39 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:40 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:41 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
mai 18 19:33:42 Thorkell mwgs4pbznn6rmxir5a7ixvrawdxa7hqn-merge-syncthing-config[148524]: curl: (7) Failed to connect to 127.0.0.1 port 8384 after 0 ms: Couldn't con>
```

in `syncthing-init.service`

No warning, no deprecation, nothing, this is bad.

My SyncThing configuration:
```
  services.syncthing = {
    enable = true;
    user = "raito";
    group = "users";
    dataDir = "/home/raito/.state/syncthing";
    configDir = "/home/raito/.config/syncthing";
    systemService = false;
  };
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade to this PR
2. Get breakage

### Expected behavior

Clear instructions on why this is happening or fixes or warnings.


### Notify maintainers

@peterhoeg @jokogr @andrew-d for the **maintainers**
@Xyz00777 @doronbehar @Lassulus for the people actively taking part in those recent changes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232679
