From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chia: 1.2.3 -> 1.2.6
Date: Sat, 28 Aug 2021 13:13:45 +0000
Message-ID: <135892.c907624882@nixpkgs.nixlore.dev>
In-Reply-To: <135892@nixpkgs.nixlore.dev>
References: <135892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135892#issuecomment-907624882
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timeout error on aarch64-linux (RPi 4)
```
_____________ TestFileKeyringSynchronization.test_multiple_writers _____________

self = <tests.core.util.test_file_keyring_synchronization.TestFileKeyringSynchronization testMethod=test_multiple_writers>

    @using_temp_file_keyring()
    def test_multiple_writers(self):
        num_workers = 20
        keyring_path = str(KeyringWrapper.get_shared_instance().keyring.keyring_path)
        passphrase_list = list(
            map(lambda x: ("test-service", f"test-user-{x}", f"passphrase {x}", keyring_path), range(num_workers))
        )

        # When: spinning off children to each set a passphrase concurrently
        with Pool(processes=num_workers) as pool:
            res = pool.starmap_async(dummy_set_passphrase, passphrase_list)
>           res.get(timeout=10)  # 10 second timeout to prevent a bad test from spoiling the fun

tests/core/util/test_file_keyring_synchronization.py:87:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <multiprocessing.pool.MapResult object at 0x7ff00c6e50>, timeout = 10

    def get(self, timeout=None):
        self.wait(timeout)
        if not self.ready():
>           raise TimeoutError
E           multiprocessing.context.TimeoutError

/nix/store/88xnrm94m4zph83080xp01l8lv2vqdwq-python3-3.9.6/lib/python3.9/multiprocessing/pool.py:767: TimeoutError
----------------------------- Captured stdout call -----------------------------
Failed to acquire keyring writer lock after 5 seconds. Remaining attempts: 5
Failed to acquire keyring writer lock after 5 seconds. Remaining attempts: 5
Failed to acquire keyring writer lock after 5 seconds. Remaining attempts: 5
Failed to acquire keyring writer lock after 5 seconds. Remaining attempts: 5
Failed to acquire keyring writer lock after 5 seconds. Remaining attempts: 5
Failed to acquire keyring writer lock after 5 seconds. Remaining attempts: 5
Failed to acquire keyring writer lock after 5 seconds. Remaining attempts: 5
```
