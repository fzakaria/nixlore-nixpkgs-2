From: "wakira" <wakira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.mirakurun: access to smartcards denied by policykit
Date: Fri, 07 May 2021 15:31:41 +0000
Message-ID: <122039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122039
X-GitHub-Login: wakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After #97440, pcscd is compiled with policykit support and the default policy allows access only from active session.

This breaks the mirakurun module causing arib-b25 decoding to fail.

systemd journal of pcscd.service
```
pcscd[3910]: 00000000 auth.c:137:IsClientAuthorized() Process 3909 (user: 996) is NOT authorized for action: access_pcsc
pcscd[3910]: 00000070 winscard_svc.c:335:ContextThread() Rejected unauthorized PC/SC client
...
```

I was able to work around this issue by
```
  security.polkit.extraConfig = ''
      polkit.addRule(function(action, subject) {
        if ((action.id == "org.debian.pcsc-lite.access_pcsc" ||
          action.id == "org.debian.pcsc-lite.access_card") &&
          subject.user == "mirakurun") {
          return polkit.Result.YES;
        }
      });
  '';
```

I think we should add that to the mirakurun module.

**Notify maintainers**
@midchildan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122039
