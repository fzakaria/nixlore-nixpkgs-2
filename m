From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: 2.1.1 -> 2.1.2
Date: Tue, 05 Jan 2021 05:59:31 +0000
Message-ID: <107550.c754417942@nixpkgs.nixlore.dev>
In-Reply-To: <107550@nixpkgs.nixlore.dev>
References: <107550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107550#issuecomment-754417942
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only failing test looks like it might be something about the filesystem and mtimes?
```
=================================== FAILURES ===================================
_______________________ TestDeferredRead.test_time_check _______________________

self = <pydicom.tests.test_filereader.TestDeferredRead object at 0x1222b7c10>

    def test_time_check(self):
        """Deferred read warns if file has been modified"""
        ds = dcmread(self.testfile_name, defer_size="2 kB")
        from time import sleep
    
        sleep(0.1)
        with open(self.testfile_name, "r+") as f:
            f.write("\0")  # "touch" the file
    
        msg = r"Deferred read warning -- file modification time has changed"
        with pytest.warns(UserWarning, match=msg):
>           ds.PixelData
E           Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) was emitted. The list of emitted warnings is: [].
```
Maybe that test could just be disabled.
