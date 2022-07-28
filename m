From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.flask_login: 0.6.1 -> 0.6.2
Date: Thu, 28 Jul 2022 22:05:30 +0000
Message-ID: <182991.c1198676916@nixpkgs.nixlore.dev>
In-Reply-To: <182991@nixpkgs.nixlore.dev>
References: <182991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182991#issuecomment-1198676916
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also breaks `flask-security-too`:
```
self = <flask_security.forms.ChangePasswordForm object at 0x1104574f0>

    def validate(self):
        if not super().validate():
            return False
    
        self.password.data = _security._password_util.normalize(self.password.data)
>       if not current_user.verify_and_update_password(self.password.data):
E       AttributeError: 'AnonymousUser' object has no attribute 'verify_and_update_password'
```
among other test failures
