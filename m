From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Login page timeout in dokuwiki module when no https
Date: Sun, 02 Aug 2020 12:57:54 +0000
Message-ID: <94550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94550
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dokuwiki login page does not work (timeout) when https is not enabled in the webserver.  

Steps to reproduce the behavior:  
Add some user using the usersFile option and disable ```nginx.useACMEHost``` and ```nginx.forceSSL``` options.
Click on "Log In" in the top right, fill in form, and click the login button. The page now redirects to a non-existing https url.

Disabling these options should allow Dokuwiki to work on a non-HTTPS enabled webserver.  
Currently when trying to login, the page will time out as the wiki redirects the user to a https version of the url.

While the default https enabled webserver is good for security, it is not always needed or wanted.  
For example, when you have the wiki on an internal trusted network with no access from the internet such as a wireguard VPN of a few personal devices. In that situation, the SSL adds no value and makes it harder to use, as you would need to distribute self signed certificates to all your devices.  

@dadada 
@1000101

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94550
