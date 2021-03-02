From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.19.1 -> 4.19.2
Date: Tue, 02 Mar 2021 06:30:36 +0000
Message-ID: <114729.c788652524@nixpkgs.nixlore.dev>
In-Reply-To: <114729@nixpkgs.nixlore.dev>
References: <114729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114729#issuecomment-788652524
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under heavy load, i3ipc seems to fail a test that tries to 
```
     raise self.socket_error
  Xlib.error.ConnectionClosedError: Display connection closed by server
      e = self.d.next_event()
    File "/nix/store/27hsi1ssdl10p1xjkf6zg9as13n2sd65-python3.8-xlib-0.29/lib/python3.8/site-packages/Xlib/display.py", line 187, in next_event
      return self.display.next_event()
    File "/nix/store/27hsi1ssdl10p1xjkf6zg9as13n2sd65-python3.8-xlib-0.29/lib/python3.8/site-packages/Xlib/protocol/display.py", line 217, in next_event
      self.send_and_recv(event = 1)
    File "/nix/store/27hsi1ssdl10p1xjkf6zg9as13n2sd65-python3.8-xlib-0.29/lib/python3.8/site-packages/Xlib/protocol/display.py", line 609, in send_and_recv
      raise self.socket_error
  Xlib.error.ConnectionClosedError: Display connection closed by server
```

Re-trying the build is successful.
