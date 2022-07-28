From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.flask_login: 0.6.1 -> 0.6.2
Date: Thu, 28 Jul 2022 21:57:35 +0000
Message-ID: <182991.c1198671700@nixpkgs.nixlore.dev>
In-Reply-To: <182991@nixpkgs.nixlore.dev>
References: <182991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182991#issuecomment-1198671700
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `sqlalchemy-continuum`
```
________________ TestFlaskPlugin.test_versioning_inside_request ________________

self = <tests.plugins.test_flask.TestFlaskPlugin object at 0x111f2a5b0>

    def test_versioning_inside_request(self):
        user = self.User(name=u'Rambo')
        self.session.add(user)
        self.session.commit()
        self.login(user)
        self.client.get(url_for('.test_simple_flush'))
    
        article = self.session.query(self.Article).first()
        tx = article.versions[-1].transaction
>       assert tx.user.id == user.id
E       AttributeError: 'NoneType' object has no attribute 'id'

tests/plugins/test_flask.py:122: AttributeError
```
