From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: consider: mpv should use ffmpeg-full to include things like v4l2 support, etc
Date: Thu, 20 Jul 2023 20:18:55 +0000
Message-ID: <244565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244565
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to use mpv to decode v4l2 doesn't work:
```
nu> ssh $"cole@(^tailscale ip --4 rocky)" "dd if=/dev/video0" | mpv av://v4l2:/dev/stdin                                                                                    
[lavf] Unknown lavf format v4l2                                                                                                                                             
Failed to recognize file format.   
```

I suspect this is because mpv pull in ffmpeg_5 and doesn't set it to have full deps, so the ffmpeg in mpv doesn't have v4l2 support.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to use mpv with  v4l2.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244565
