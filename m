From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview: hotfix build
Date: Fri, 27 May 2022 18:27:09 +0000
Message-ID: <174738.c1139918851@nixpkgs.nixlore.dev>
In-Reply-To: <174738@nixpkgs.nixlore.dev>
References: <174738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174738#issuecomment-1139918851
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this not using qt515?

I tried it and the build failed:
```
/build/pulseview-0.4.1/pv/util.cpp: In function 'QString pv::util::format_time_si(const Timestamp&, pv::util::SIPrefix, unsigned int, QString, bool)':
/build/pulseview-0.4.1/pv/util.cpp:140:20: error: no match for 'operator<<' (operand types are 'QTextStream' and '<unresolved overloaded function type>')
  140 |                 ts << forcesign;                                                                                                                                                                           
      |                 ~~~^~~~~~~~~~~~                                                                  
In file included from /nix/store/c1689g47c3czifhhg8djd657m1pv62pl-qtbase-5.15.3-dev/include/QtCore/qdebug.h:49,
                 from /nix/store/c1689g47c3czifhhg8djd657m1pv62pl-qtbase-5.15.3-dev/include/QtCore/QDebug:1,                                                                                   
                 from /build/pulseview-0.4.1/pv/util.cpp:28:                                                                                                                                                       
/nix/store/c1689g47c3czifhhg8djd657m1pv62pl-qtbase-5.15.3-dev/include/QtCore/qtextstream.h:174:18: note: candidate: 'QTextStream& QTextStream::operator<<(QChar)'                                                  
  174 |     QTextStream &operator<<(QChar ch);
      |                  ^~~~~~~~                                                                        
/nix/store/c1689g47c3czifhhg8djd657m1pv62pl-qtbase-5.15.3-dev/include/QtCore/qtextstream.h:174:35: note:   no known conversion for argument 1 from '<unresolved overloaded function type>' to 'QChar'
  174 |     QTextStream &operator<<(QChar ch);
```
Yes, would be nice to use qt515 as that doesn't have custom stdenv.
