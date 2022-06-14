From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python38Packages.flask_sqlachemy build fails on test_session_scoping_changing
Date: Tue, 14 Jun 2022 16:36:17 +0000
Message-ID: <177663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177663
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build .#python38Packages.flask_sqlalchemy`

### Build log
```
=================================== FAILURES ===================================
________________________ test_session_scoping_changing _________________________

app = <Flask 'test_sessions'>

    def test_session_scoping_changing(app):
        def scopefunc():
            return id(dict())
    
        db = fsa.SQLAlchemy(app, session_options=dict(scopefunc=scopefunc))
    
        class FOOBar(db.Model):
            id = db.Column(db.Integer, primary_key=True)
    
        db.create_all()
    
        with app.test_request_context():
            fb = FOOBar()
            db.session.add(fb)
>           assert fb not in db.session  # because a new scope is generated on each call
E           assert <FOOBar (transient 4579763152)> not in <sqlalchemy.orm.scoping.scoped_session object at 0x110f90a30>
E            +  where <sqlalchemy.orm.scoping.scoped_session object at 0x110f90a30> = <SQLAlchemy engine=sqlite:///:memory:>.session

tests/test_sessions.py:33: AssertionError
```
### Additional context
Works fine on `x86_64-linux`, `aarch64-linux`, fails on `x86_64-darwin` and `aarch64-darwin`.

### Notify maintainers
@Gerschtli

### Metadata
```console
 % nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.0pre20220512_d354fc3`
 - channels(root): `"nixpkgs-22.05pre336690.f225322e3be"`
 - nixpkgs: `/User
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177663
