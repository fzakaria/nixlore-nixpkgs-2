From: "anti-social" <anti-social@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inconsistent Mosquitto ACL rules
Date: Fri, 27 May 2022 16:43:27 +0000
Message-ID: <174971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174971
X-GitHub-Login: anti-social
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Mosquitto's global listener ACL allows to describe patterns, but user's ACL does not. User's ACLs are always prepended with `topic` prefix.

### Steps To Reproduce

Following configuration:

```nix
services.mosquitto = {
  enable = true;
  listeners = [
    {
      acl = [ "topic readwrite #" ];
      users = {
        iot_device = {
          password = "12345678";
          acl = [
            "topic write tasmota/discovery/#" 
            "topic write homeassistant/#" 
            "pattern read cmnd/tasmota/%c/#"
            "pattern write stat/tasmota/%c/#"
            "pattern write tele/tasmota/%c/#"
          ];
        };
    }
  ];
};
```

produces an invalid ACL configuration:

```
topic readwrite #
user iot_device
topic topic write tasmota/discovery/#
topic topic write homeassistant/#
topic pattern read cmnd/tasmota/%c/#
topic pattern write stat/tasmota/%c/#
topic pattern write tele/tasmota/%c/#
```

### Expected behavior

I would expect that user's ACL syntax is the same as listener's.

For backward compatibility it's worth to add `topic` prefix if an ACL rule is not started with `topic` or `pattern`.

### Additional context

https://github.com/NixOS/nixpkgs/blob/023e25264cb8022f93ecdff5f28c4a8762cb34ec/nixos/modules/services/networking/mosquitto.nix#L150

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174971
