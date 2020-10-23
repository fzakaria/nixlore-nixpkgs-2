From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE network settings don't work in 20.09
Date: Fri, 23 Oct 2020 13:09:26 +0000
Message-ID: <101460.c715330490@nixpkgs.nixlore.dev>
In-Reply-To: <101460@nixpkgs.nixlore.dev>
References: <101460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101460#issuecomment-715330490
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken

```
$ kcmshell5 networkmanagement                                                                                                                                                                    
file:///run/current-system/sw/share/kcm_networkmanagement/qml/main.qml:197:5: Dialog is not a type 
             } 
         ^
QObject::connect: Cannot connect (null)::selectedConnectionChanged(QString) to KCMNetworkmanagement::onSelectedConnectionChanged(QString)
QObject::connect: Cannot connect (null)::requestCreateConnection(int,QString,QString,bool) to KCMNetworkmanagement::onRequestCreateConnection(int,QString,QString,bool)
QObject::connect: Cannot connect (null)::requestExportConnection(QString) to KCMNetworkmanagement::onRequestExportConnection(QString)
QObject::connect: Cannot connect (null)::requestToChangeConnection(QString,QString) to KCMNetworkmanagement::onRequestToChangeConnection(QString,QString)
Selecting active connection: "d9f2d2b0-2a0e-4133-a5a3-48092869e233"
plasma-nm: Last scan finished  771 ms ago and last request scan was sent  0 ms ago, Skipping scanning interface: "wlp2s0"
plasma-nm: Rescheduling a request scan for "wlp2s0" in 9229
```

Working

```
$ kcmshell5 networkmanagement                                                                                                                                                                                                   
file:///run/current-system/sw/share/kcm_networkmanagement/qml/main.qml:82: TypeError: Value is null and could not be converted to an object
Selecting active connection: "b34501f7-6457-4f7a-a33b-5449385a64b4"
```
