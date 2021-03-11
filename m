From: "ilikeavocadoes" <ilikeavocadoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tribler needs update from 7.4.4 to 7.5.1
Date: Thu, 11 Mar 2021 11:16:37 +0000
Message-ID: <93053.c796662494@nixpkgs.nixlore.dev>
In-Reply-To: <93053@nixpkgs.nixlore.dev>
References: <93053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93053#issuecomment-796662494
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of Tribler in nixpkgs crashes upon startup with this message:
```
Traceback (most recent call last):
  File "/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/TriblerGUI/event_request_manager.py", line 114, in on_read_data
    raise RuntimeError(json_dict["event"]["text"])
RuntimeError: [Failure instance: Traceback: <class 'ValueError'>: Nonce must be between 8 and 128 bytes
/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/Tribler/pyipv8/ipv8/messaging/anonymization/community.py:74:inner_wrapper
/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/Tribler/pyipv8/ipv8/messaging/anonymization/community.py:749:on_create
/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/Tribler/pyipv8/ipv8/util.py:76:addCallback
/nix/store/azzbbxp33hrkzbp02yn6nz1ipm7q38gv-python3.8-Twisted-20.3.0/lib/python3.8/site-packages/twisted/internet/defer.py:311:addCallbacks
--- <exception caught here> ---
/nix/store/azzbbxp33hrkzbp02yn6nz1ipm7q38gv-python3.8-Twisted-20.3.0/lib/python3.8/site-packages/twisted/internet/defer.py:654:_runCallbacks
/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/Tribler/pyipv8/ipv8/messaging/anonymization/community.py:745:determined_to_join
/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/Tribler/community/triblertunnel/community.py:458:join_circuit
/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/Tribler/pyipv8/ipv8/messaging/anonymization/community.py:728:join_circuit
/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/Tribler/pyipv8/ipv8/messaging/anonymization/tunnelcrypto.py:82:encrypt_str
/nix/store/al6x0pk1n8hkjn2bjchbfzs2akn16p9c-python3.8-cryptography-3.4.6/lib/python3.8/site-packages/cryptography/hazmat/primitives/ciphers/aead.py:189:encrypt
/nix/store/al6x0pk1n8hkjn2bjchbfzs2akn16p9c-python3.8-cryptography-3.4.6/lib/python3.8/site-packages/cryptography/hazmat/primitives/ciphers/aead.py:214:_check_params
]
```
or randomly with this message:
```
Traceback (most recent call last):
  File "/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/TriblerGUI/event_request_manager.py", line 114, in on_read_data
    raise RuntimeError(json_dict["event"]["text"])
RuntimeError: [Failure instance: Traceback: <class 'TypeError'>: No Python class registered for C++ class libtorrent::flags::bitfield_flag<unsigned char, libtorrent::connection_type_tag, void>
/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/threading.py:932:_bootstrap_inner
/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/threading.py:870:run
/nix/store/azzbbxp33hrkzbp02yn6nz1ipm7q38gv-python3.8-Twisted-20.3.0/lib/python3.8/site-packages/twisted/_threads/_threadworker.py:46:work
/nix/store/azzbbxp33hrkzbp02yn6nz1ipm7q38gv-python3.8-Twisted-20.3.0/lib/python3.8/site-packages/twisted/_threads/_team.py:190:doWork
--- <exception caught here> ---
/nix/store/azzbbxp33hrkzbp02yn6nz1ipm7q38gv-python3.8-Twisted-20.3.0/lib/python3.8/site-packages/twisted/python/threadpool.py:250:inContext
/nix/store/azzbbxp33hrkzbp02yn6nz1ipm7q38gv-python3.8-Twisted-20.3.0/lib/python3.8/site-packages/twisted/python/threadpool.py:266:<lambda>
/nix/store/azzbbxp33hrkzbp02yn6nz1ipm7q38gv-python3.8-Twisted-20.3.0/lib/python3.8/site-packages/twisted/python/context.py:122:callWithContext
/nix/store/azzbbxp33hrkzbp02yn6nz1ipm7q38gv-python3.8-Twisted-20.3.0/lib/python3.8/site-packages/twisted/python/context.py:85:callWithContext
/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/Tribler/Core/APIImplementation/LaunchManyCore.py:560:sesscb_states_callback
/nix/store/i4kgcgbjx550a59fsy7zq0nww5zcniz8-tribler-7.4.4/Tribler/Core/Libtorrent/LibtorrentDownloadImpl.py:892:get_peerlist
]
```
