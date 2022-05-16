From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.watchdog: fix darwin-x86_64 build
Date: Mon, 16 May 2022 21:14:14 +0000
Message-ID: <171388.c1128143446@nixpkgs.nixlore.dev>
In-Reply-To: <171388@nixpkgs.nixlore.dev>
References: <171388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171388#issuecomment-1128143446
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
_______________________ test_separate_consecutive_moves ________________________

    @pytest.mark.flaky(max_runs=5, min_passes=1, rerun_filter=rerun_filter)
    def test_separate_consecutive_moves():
        mkdir(p('dir1'))
        mkfile(p('dir1', 'a'))
        mkfile(p('b'))
        start_watching(p('dir1'))
        mv(p('dir1', 'a'), p('c'))
        mv(p('b'), p('dir1', 'd'))
    
        dir_modif = DirModifiedEvent(p('dir1'))
        a_deleted = FileDeletedEvent(p('dir1', 'a'))
        d_created = FileCreatedEvent(p('dir1', 'd'))
    
        expected_events = [a_deleted, dir_modif, d_created, dir_modif]
    
        if platform.is_windows():
            expected_events = [a_deleted, d_created]
    
        if platform.is_bsd() or platform.is_darwin():
            # Due to the way kqueue works, we can't really order
            # 'Created' and 'Deleted' events in time, so creation queues first
            expected_events = [d_created, a_deleted, dir_modif, dir_modif]
    
        for expected_event in expected_events:
>           expect_event(expected_event)

a_deleted  = <FileDeletedEvent: event_type=deleted, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/dir1/a', is_directory=False>
d_created  = <FileCreatedEvent: event_type=created, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/dir1/d', is_directory=False>
dir_modif  = <DirModifiedEvent: event_type=modified, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/dir1', is_directory=True>
expected_event = <FileCreatedEvent: event_type=created, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/dir1/d', is_directory=False>
expected_events = [<FileCreatedEvent: event_type=created, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/di...t_type=modified, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/dir1', is_directory=True>]

tests/test_emitter.py:343: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

expected_event = <FileCreatedEvent: event_type=created, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/dir1/d', is_directory=False>
timeout = 2

    def expect_event(expected_event, timeout=2):
        """ Utility function to wait up to `timeout` seconds for an `event_type` for `path` to show up in the queue.
    
        Provides some robustness for the otherwise flaky nature of asynchronous notifications.
        """
        try:
            event = event_queue.get(timeout=timeout)[0]
>           assert event == expected_event
E           AssertionError: assert <FileDeletedEvent: event_type=deleted, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/dir1/a', is_directory=False> == <FileCreatedEvent: event_type=created, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/dir1/d', is_directory=False>

event      = <FileDeletedEvent: event_type=deleted, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/dir1/a', is_directory=False>
expected_event = <FileCreatedEvent: event_type=created, src_path='/private/tmp/nix-build-python3.9-watchdog-2.1.7.drv-0/tmpkj5_dju1/dir1/d', is_directory=False>
timeout    = 2

tests/test_emitter.py:98: AssertionError
```
