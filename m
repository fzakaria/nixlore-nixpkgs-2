From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirage: 0.5.2 -> 0.6.4
Date: Mon, 14 Dec 2020 22:03:24 +0000
Message-ID: <99121.c744738719@nixpkgs.nixlore.dev>
In-Reply-To: <99121@nixpkgs.nixlore.dev>
References: <99121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99121#issuecomment-744738719
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The windows launches (therefore QML cache works just fine) and displays

`Unexpected error occured: OlmAccountError`
```
load_saved_accounts.<some uid>

Traceback (most recent call last):
  File "qrc:/src/backend/qml_bridge.py", line 83, in on_done
    result = future.result()
  File "/nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/python3.8/concurrent/futures/_base.py", line 432, in result
    return self.__get_result()
  File "/nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/python3.8/concurrent/futures/_base.py", line 388, in __get_result
    raise self._exception
  File "qrc:/src/backend/backend.py", line 295, in load_saved_accounts
    return await asyncio.gather(*(
  File "qrc:/src/backend/backend.py", line 284, in resume
    await self.resume_client(
  File "qrc:/src/backend/backend.py", line 272, in resume_client
    await client.resume(user_id, token, device_id, state, status_msg)
  File "qrc:/src/backend/matrix_client.py", line 311, in resume
    self.restore_login(user_id, device_id, access_token)
  File "/nix/store/qssk7fsipsl6chwfr3kn9fcx9yp0pr7d-python3.8-matrix-nio-0.15.1/lib/python3.8/site-packages/nio/client/base_client.py", line 406, in restore_login
    self.load_store()
  File "/nix/store/qssk7fsipsl6chwfr3kn9fcx9yp0pr7d-python3.8-matrix-nio-0.15.1/lib/python3.8/site-packages/nio/client/base_client.py", line 382, in load_store
    self.olm = Olm(self.user_id, self.device_id, self.store)
  File "/nix/store/qssk7fsipsl6chwfr3kn9fcx9yp0pr7d-python3.8-matrix-nio-0.15.1/lib/python3.8/site-packages/nio/crypto/olm_machine.py", line 213, in __init__
    account = self.store.load_account()  # type: ignore
  File "/nix/store/qssk7fsipsl6chwfr3kn9fcx9yp0pr7d-python3.8-matrix-nio-0.15.1/lib/python3.8/site-packages/nio/store/database.py", line 166, in load_account
    return OlmAccount.from_pickle(
  File "/nix/store/qssk7fsipsl6chwfr3kn9fcx9yp0pr7d-python3.8-matrix-nio-0.15.1/lib/python3.8/site-packages/nio/crypto/sessions.py", line 45, in from_pickle
    account = super().from_pickle(pickle, passphrase)
  File "/nix/store/bxipga1mp2s3vgclma5linvjyn0ailwf-python3.8-python-olm-3.1.5/lib/python3.8/site-packages/olm/account.py", line 166, in from_pickle
    obj._check_error(ret)
  File "/nix/store/bxipga1mp2s3vgclma5linvjyn0ailwf-python3.8-python-olm-3.1.5/lib/python3.8/site-packages/olm/account.py", line 99, in _check_error
    raise OlmAccountError(last_error)
olm.account.OlmAccountError: UNKNOWN_PICKLE_VERSION
```
