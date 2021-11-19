From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.alembic: 1.7.4 -> 1.7.5
Date: Fri, 19 Nov 2021 20:09:32 +0000
Message-ID: <146656.c974399755@nixpkgs.nixlore.dev>
In-Reply-To: <146656@nixpkgs.nixlore.dev>
References: <146656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146656#issuecomment-974399755
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python38Packages.jupyterhub` was flaky for me on its first run on x86_64 linux, but I don't imagine it's anything new:
```
___________________________ test_single_user_spawner ___________________________

app = <jupyterhub.tests.mocking.MockHub object at 0x7fffda9e5970>
request = <FixtureRequest for <Function test_single_user_spawner>>

    async def test_single_user_spawner(app, request):
        orm_user = app.db.query(orm.User).first()
        user = app.users[orm_user]
        spawner = user.spawner
        spawner.cmd = ['/nix/store/2gyybdgjskal2fmvw025lsgfv9k99dbc-python3.8-jupyterhub-1.3.0/bin/jupyterhub-singleuser']
        await user.spawn()
        assert spawner.server.ip == '127.0.0.1'
        assert spawner.server.port > 0
        await wait_for_spawner(spawner)
        status = await spawner.poll()
        assert status is None
        await spawner.stop()
        status = await spawner.poll()
>       assert status == 0
E       assert -2 == 0

jupyterhub/tests/test_spawner.py:118: AssertionError
```
